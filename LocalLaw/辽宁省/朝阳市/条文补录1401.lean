import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、保护优先、合理利用、传承发展的原则，
并列原则核对
-/
def check_5a7a2972cd09_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["保护优先", "合理利用", "传承发展"]⟩
theorem rule_5a7a2972cd09_3 (e : Evidence) :
    review check_5a7a2972cd09_3 e = .unmet ↔ gap check_5a7a2972cd09_3 e :=
  gap_iff check_5a7a2972cd09_3 e
example : tests check_5a7a2972cd09_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第十条（节选）　供热计量和室温调控装置应当符合国家相关标准，
标准规范核对
-/
def check_61d3247671f5_10 : Rule := ⟨.technical, "供热计量和室温调控装置", "符合", "国家相关标准", []⟩
theorem rule_61d3247671f5_10 (e : Evidence) :
    review check_61d3247671f5_10 e = .unmet ↔ gap check_61d3247671f5_10 e :=
  gap_iff check_61d3247671f5_10 e
example : tests check_61d3247671f5_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第十二条（节选）　绿化养护应当符合城市绿化养护技术规范和标准。
标准规范核对
-/
def check_b64c880e607e_12 : Rule := ⟨.technical, "绿化养护", "符合", "城市绿化养护技术规范和标准", []⟩
theorem rule_b64c880e607e_12 (e : Evidence) :
    review check_b64c880e607e_12 e = .unmet ↔ gap check_b64c880e607e_12 e :=
  gap_iff check_b64c880e607e_12 e
example : tests check_b64c880e607e_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第四条（节选）　设置户外广告和招牌应当符合城市容貌标准，
标准规范核对
-/
def check_7f7d1a29a307_4 : Rule := ⟨.technical, "设置户外广告和招牌", "符合", "城市容貌标准", []⟩
theorem rule_7f7d1a29a307_4 (e : Evidence) :
    review check_7f7d1a29a307_4 e = .unmet ↔ gap check_7f7d1a29a307_4 e :=
  gap_iff check_7f7d1a29a307_4 e
example : tests check_7f7d1a29a307_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第三条（节选）　矿山生态修复应当坚持科学规划、系统修复、因地制宜、分类施策、谁开发谁修复、谁破坏谁治理、谁投资谁受益的原则。
并列原则核对
-/
def check_727bdd820ceb_3 : Rule := ⟨.principles, "矿山生态修复", "坚持", "科学规划", ["系统修复", "因地制宜", "分类施策", "谁开发谁修复", "谁破坏谁治理", "谁投资谁受益"]⟩
theorem rule_727bdd820ceb_3 (e : Evidence) :
    review check_727bdd820ceb_3 e = .unmet ↔ gap check_727bdd820ceb_3 e :=
  gap_iff check_727bdd820ceb_3 e
example : tests check_727bdd820ceb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第四条（节选）　社会信用体系建设工作应当坚持党委领导、政府主导、社会共建、信息共享、奖惩结合的原则。
并列原则核对
-/
def check_a432044acb04_4 : Rule := ⟨.principles, "社会信用体系建设工作", "坚持", "党委领导", ["政府主导", "社会共建", "信息共享", "奖惩结合"]⟩
theorem rule_a432044acb04_4 (e : Evidence) :
    review check_a432044acb04_4 e = .unmet ↔ gap check_a432044acb04_4 e :=
  gap_iff check_a432044acb04_4 e
example : tests check_a432044acb04_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
