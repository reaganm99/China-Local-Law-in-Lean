import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第九条（节选）　专属网格的划分标准、服务管理事项和管理办法，由市网格化工作机构会同有关主管部门（单位）制定。
明列事项的承办核对
-/
def check_d6dd2227706e_9 : Rule :=
  ⟨"专属网格的划分标准、服务管理事项和管理办法", .matter, "市网格化工作机构会同有关主管部门（单位）制定"⟩
theorem rule_d6dd2227706e_9 (e : Evidence) :
    review check_d6dd2227706e_9 e = .recorded ↔ e.scope check_d6dd2227706e_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d6dd2227706e_9 e = .yes ∧ e.office check_d6dd2227706e_9.handling = .yes ∧
      e.action check_d6dd2227706e_9.handling = .yes :=
  recorded_iff check_d6dd2227706e_9 e
example : tests check_d6dd2227706e_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第十二条（节选）　已经确定为市级以上文物保护单位的老窖池、老作坊、储酒空间和古遗址，市级以上与白酒传统酿造技艺相关的非物质文化遗产代表性项目及其代表性传承人，由市人民政府列入名录。
明列事项的承办核对
-/
def check_98c468a8704c_12 : Rule :=
  ⟨"已经确定为市级以上文物保护单位的老窖池、老作坊、储酒空间和古遗址，市级以上与白酒传统酿造技艺相关的非物质文化遗产代表性项目及其代表性传承人", .matter, "市人民政府列入名录"⟩
theorem rule_98c468a8704c_12 (e : Evidence) :
    review check_98c468a8704c_12 e = .recorded ↔ e.scope check_98c468a8704c_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_98c468a8704c_12 e = .yes ∧ e.office check_98c468a8704c_12.handling = .yes ∧
      e.action check_98c468a8704c_12.handling = .yes :=
  recorded_iff check_98c468a8704c_12 e
example : tests check_98c468a8704c_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
