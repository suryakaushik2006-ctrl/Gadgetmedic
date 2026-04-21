package com.xlx.samplen.test.batch;

import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.batch.BaseBatchHandler;
import com.xlx.commonn.batch.bean.BatchTaskLogBean;

public class TestTask1 extends BaseBatchHandler {
	private int runCount = 0;
	@Override
	public void executeBatchTask(BatchTaskLogBean pBatchTaskLogBean) throws Exception {
		String lMessage = ((++runCount) + " >> " + "Executing task 1; Current Time : " + BeanMetaFactory.getInstance().getDateTimeFormatter()
				.format(new java.util.Date(System.currentTimeMillis())) + "; Scheduled Time :  " + 
				BeanMetaFactory.getInstance().getDateTimeFormatter().format(pBatchTaskLogBean.getScheduledTime())
				);
		logger.debug(lMessage);
		writelnToLog(pBatchTaskLogBean, "Starting task ...");
		writelnToLog(pBatchTaskLogBean, lMessage);
		for (int lPtr=0;lPtr<10;lPtr++) {
			writelnToLog(pBatchTaskLogBean, "-----" + lPtr);
			Thread.sleep(1000);
		}
		writelnToLog(pBatchTaskLogBean, "Task completed");
		
	}
	
	@Override
	public void beforeSchedulingNextRun(BatchTaskLogBean pNextBatchTaskLogBean) {
		pNextBatchTaskLogBean.getParametersMap().put("new", "new param val");
	}

}
