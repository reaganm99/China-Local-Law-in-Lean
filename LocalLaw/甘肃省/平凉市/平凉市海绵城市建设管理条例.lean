import Std

/- 《平凉市海绵城市建设管理条例》
平凉市人民代表大会常务委员会 · 索引公布日 2023-10-30，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市海绵城市建设管理条例»

/- 原文
第二十三条　海绵城市设施运营维护责任主体应当建立海绵城市设施维护管理制度和操作规程，按照相关法律法规和规范标准，对海绵城市重要设施和监测设施进行标识、登记、巡查、清理、养护和维修，确保海绵城市设施和监测设施正常运行。
-/

/- 设施运营维护制度。设施运营维护责任主体应当建立维护管理制度和操作规程。 -/
def spongeFacilityDocumentationCompliance (responsible hasManagementSystem hasProcedures : Bool) : Bool :=
  !responsible || (hasManagementSystem && hasProcedures)

theorem maintenanceEntityNeedsProcedures (hasProcedures : Bool) :
    spongeFacilityDocumentationCompliance true true hasProcedures = true ↔ hasProcedures = true := by
  cases hasProcedures <;> decide

example : spongeFacilityDocumentationCompliance true true true = true := rfl
example : spongeFacilityDocumentationCompliance true true false = false := rfl

end LocalLaw.«甘肃省».«平凉市».«平凉市海绵城市建设管理条例»
