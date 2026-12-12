import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第六条（节选）　公民、法人和其他组织应当遵守公园绿地管理有关规定，
规定要求核对
-/
def check_556298360920_6 : Rule := ⟨.provisions, "公民、法人和其他组织", "遵守", "公园绿地管理有关规定", []⟩
theorem rule_556298360920_6 (e : Evidence) :
    review check_556298360920_6 e = .unmet ↔ gap check_556298360920_6 e :=
  gap_iff check_556298360920_6 e
example : tests check_556298360920_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第九条（节选）　在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，应当遵守相关制度和礼仪规范，
规定要求核对
-/
def check_f9df0532b0de_9 : Rule := ⟨.provisions, "在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，", "遵守", "相关制度和礼仪规范", []⟩
theorem rule_f9df0532b0de_9 (e : Evidence) :
    review check_f9df0532b0de_9 e = .unmet ↔ gap check_f9df0532b0de_9 e :=
  gap_iff check_f9df0532b0de_9 e
example : tests check_f9df0532b0de_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第二十条（节选）　向城镇污水集中处理设施和污水管网排放水污染物，应当符合国家和省规定的水污染物排放标准。
标准规范核对
-/
def check_324fa73f4996_20 : Rule := ⟨.technical, "向城镇污水集中处理设施和污水管网排放水污染物，", "符合", "国家和省规定的水污染物排放标准", []⟩
theorem rule_324fa73f4996_20 (e : Evidence) :
    review check_324fa73f4996_20 e = .unmet ↔ gap check_324fa73f4996_20 e :=
  gap_iff check_324fa73f4996_20 e
example : tests check_324fa73f4996_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
