import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第二十五条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于全国民族团结进步模范区创建工作情况的报告；（五）市人民政府关于高原经济高质量发展先行区创建工作情况的报告；（六）市人民政府关于国家生态文明高地创建工作情况的报告；（七）市人民政府关于国家固边兴边富民行动示范区创建工作情况的报告；（八）“一府一委两院”工作报告落实情况的报告；（九）市人民政府关于国有资产管理情况的报告；（十）市人民政府关于债务管理情况的报告；（十一）市人民代表大会有关专门委员会关于人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（十二）常务委员会办事机构和有关部门关于人民代表大会会议代表建议、批评和意见办理情况的报告；（十三）关于备案审查工作情况的报告；（十四）其他报告。
按项核对审议与决定事项
-/
def check_a5cd4a92aa86_25 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于全国民族团结进步模范区创建工作情况的报告", "市人民政府关于高原经济高质量发展先行区创建工作情况的报告", "市人民政府关于国家生态文明高地创建工作情况的报告", "市人民政府关于国家固边兴边富民行动示范区创建工作情况的报告", "“一府一委两院”工作报告落实情况的报告", "市人民政府关于国有资产管理情况的报告", "市人民政府关于债务管理情况的报告", "市人民代表大会有关专门委员会关于人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会办事机构和有关部门关于人民代表大会会议代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_a5cd4a92aa86_25 (i : Nat) (e : Evidence) :
    review check_a5cd4a92aa86_25 i e = positive check_a5cd4a92aa86_25.mode ↔
    e.scope check_a5cd4a92aa86_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5cd4a92aa86_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a5cd4a92aa86_25 i e
example : tests check_a5cd4a92aa86_25 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第十七条（节选）　本市倡导以下文明行为：（一）弘扬勤俭节约传统美德，树立正确消费观，养成勤俭节约消费的习惯，践行简约适度、绿色低碳的生活方式；（二）移风易俗、节俭办喜事、丧事，不大操大办、不互相攀比；（三）注重家庭、注重家教、注重家风；（四）助人为乐、拾金不昧；（五）关心关爱空巢老人、失智老人、留守儿童、留守妇女、失独家庭、残疾人等社会群体；（六）从事经营活动时，诚信守法、态度谦和、以礼待客；（七）不能以经济利益为目的，违背公序良俗和乡规民约、居民公约；（八）其他应当倡导的文明行为。
按项核对政策支持
-/
def check_ab5c970de08e_17 : Rule :=
  ⟨"本市倡导以下文明行为：", .support, ["弘扬勤俭节约传统美德，树立正确消费观，养成勤俭节约消费的习惯，践行简约适度、绿色低碳的生活方式", "移风易俗、节俭办喜事、丧事，不大操大办、不互相攀比", "注重家庭、注重家教、注重家风", "助人为乐、拾金不昧", "关心关爱空巢老人、失智老人、留守儿童、留守妇女、失独家庭、残疾人等社会群体", "从事经营活动时，诚信守法、态度谦和、以礼待客", "不能以经济利益为目的，违背公序良俗和乡规民约、居民公约", "其他应当倡导的文明行为"]⟩
theorem rule_ab5c970de08e_17 (i : Nat) (e : Evidence) :
    review check_ab5c970de08e_17 i e = positive check_ab5c970de08e_17.mode ↔
    e.scope check_ab5c970de08e_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ab5c970de08e_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ab5c970de08e_17 i e
example : tests check_ab5c970de08e_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第三十一条（节选）　学校应当采取下列措施，加强文明校园建设，保障学生健康成长：（一）坚持立德树人，培育优良校风、学风；（二）加强中华优秀文化传承教育，加强学生文明行为养成教育、礼仪礼节教育和心理健康教育；（三）完善校园文化设施，开展形式多样的校园文化活动，培育健康向上的校园文化；（四）净化、绿化、美化校园环境，建设美丽校园；（五）加强法治宣传教育，防止校园欺凌，建设安全文明校园；（六）法律法规规定的其他措施。
按项核对办理要求
-/
def check_ab5c970de08e_31 : Rule :=
  ⟨"学校应当采取下列措施，加强文明校园建设，保障学生健康成长：", .duty, ["坚持立德树人，培育优良校风、学风", "加强中华优秀文化传承教育，加强学生文明行为养成教育、礼仪礼节教育和心理健康教育", "完善校园文化设施，开展形式多样的校园文化活动，培育健康向上的校园文化", "净化、绿化、美化校园环境，建设美丽校园", "加强法治宣传教育，防止校园欺凌，建设安全文明校园", "法律法规规定的其他措施"]⟩
theorem rule_ab5c970de08e_31 (i : Nat) (e : Evidence) :
    review check_ab5c970de08e_31 i e = positive check_ab5c970de08e_31.mode ↔
    e.scope check_ab5c970de08e_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ab5c970de08e_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ab5c970de08e_31 i e
example : tests check_ab5c970de08e_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
