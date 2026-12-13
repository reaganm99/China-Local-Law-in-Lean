import Std

/- 《吴忠市海绵城市建设管理条例》
吴忠市人民代表大会常务委员会 · 索引公布日 2026-05-25，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市海绵城市建设管理条例»

/- 原文
第十六条　海绵城市设施在国家规定及施工合同约定的保修范围和保修期限内的，由建设单位或者其合同约定的单位负责运行维护和管理；超过保修范围和保修期限或者无明确约定的，按照下列规定确定运行维护责任人：
（一）城市道路、广场、公园绿地、排水防涝设施、城市水系等项目中的海绵城市设施，由相关主管部门或者其委托的单位负责运行维护；
（二）通过政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运行维护；
（三）公共建筑、住宅小区、厂区等区域的海绵城市设施，由所有权人或者其委托的单位负责运行维护；
（四）其他海绵城市设施，由所有权人或者其委托的单位负责运行维护。
按照前款规定无法确定海绵城市设施运行维护责任人的，由实际管理人或者使用人进行运行维护。
-/

/- 维护责任人的实际管理人或使用人兜底。按第一款无法确定责任人时，由实际管理人或使用人维护。 -/
def fallbackMaintainer (priorDetermination actualManager user : Bool) : Bool := !priorDetermination && (actualManager || user)
theorem fallbackMaintainer_holds : fallbackMaintainer false false true := by decide
example : fallbackMaintainer false false true := by decide
example : ¬ (fallbackMaintainer true false true) := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市海绵城市建设管理条例»
