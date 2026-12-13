import Std

/- 《佛山市海绵城市建设管理条例》
佛山市人民代表大会常务委员会 · 索引公布日 2026-02-04，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市海绵城市建设管理条例»

/- 原文
第十五条　海绵城市建设项目运行维护管理单位应当按照相关规定、技术标准和规范，建立健全运行维护管理制度和操作规程，采用技术监测手段，并配备专人管理；落实病媒生物预防控制管理相关规定；定期对设施进行监测评估，确保设施功能正常、安全运行，并根据需要在海绵城市设施和监测设施上设置提醒、警示标志。
-/

/- 设施定期监测评估及按需设置标志。运行维护单位应定期监测评估，并根据需要设置提醒、警示标志。 -/
def meetsMonitoringAndSignDuties (regularAssessment signsNeeded signsInstalled : Bool) : Bool :=
  regularAssessment && (!signsNeeded || signsInstalled)
theorem requiredSignMissing (regularAssessment : Bool) :
    meetsMonitoringAndSignDuties regularAssessment true false = false := by
  simp [meetsMonitoringAndSignDuties]
example : meetsMonitoringAndSignDuties true false false = true := by rfl
example : meetsMonitoringAndSignDuties false true true = false := by rfl

end LocalLaw.«广东省».«佛山市».«佛山市海绵城市建设管理条例»
