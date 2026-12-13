import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第二十八条（节选）　国有企业、事业单位依法对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入本单位当年工资总额，不受本单位当年工资总额限制，不纳入本单位工资总额基数。
明示条件下不受特定限制
-/
inductive ExpressRelation_47414119b925_28 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_47414119b925_28 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_47414119b925_28 × String) :=
  if sameMatter && applies "国有企业、事业单位依法对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入本单位当年工资总额，" && !hasException then some (.restrictionLifted, "本单位当年工资总额限制") else none
theorem rule_47414119b925_28 (s : String → Bool) (linked excepted : Bool) :
    check_47414119b925_28 s linked excepted = some (.restrictionLifted, "本单位当年工资总额限制") ↔
    linked = true ∧ s "国有企业、事业单位依法对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入本单位当年工资总额，" = true ∧ excepted = false := by
  simp [check_47414119b925_28, and_assoc]
example : check_47414119b925_28 (fun _ => true) true false = some (.restrictionLifted, "本单位当年工资总额限制") := rfl
example : check_47414119b925_28 (fun _ => true) true true = none := rfl
example : check_47414119b925_28 (fun _ => false) true false = none := rfl
example : check_47414119b925_28 (fun _ => true) false false = none := rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第四条（节选）　行政执法活动依法接受国家权力机关的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_012111d661a3_4 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_012111d661a3_4 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_012111d661a3_4 × String) :=
  if sameMatter && applies "行政执法活动依法" && !hasException then some (.oversight, "国家权力机关的监督") else none
theorem rule_012111d661a3_4 (s : String → Bool) (linked excepted : Bool) :
    check_012111d661a3_4 s linked excepted = some (.oversight, "国家权力机关的监督") ↔
    linked = true ∧ s "行政执法活动依法" = true ∧ excepted = false := by
  simp [check_012111d661a3_4, and_assoc]
example : check_012111d661a3_4 (fun _ => true) true false = some (.oversight, "国家权力机关的监督") := rfl
example : check_012111d661a3_4 (fun _ => true) true true = none := rfl
example : check_012111d661a3_4 (fun _ => false) true false = none := rfl
example : check_012111d661a3_4 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
