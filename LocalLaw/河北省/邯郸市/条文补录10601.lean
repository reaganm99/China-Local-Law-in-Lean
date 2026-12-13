import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第三十一条（节选）　市人民代表大会常务委员会主任会议、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名提出法规案的，在常务委员会会议审议前，由市人民代表大会常务委员会党组提交市委常委会会议研究。
所列节点之前的承办核对
-/
def check_578ea3df8164_31 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名提出法规案的，在常务委员会会议审议前", .earlier, "市人民代表大会常务委员会党组提交市委常委会会议研究"⟩
theorem rule_578ea3df8164_31 (e : Evidence) :
    review check_578ea3df8164_31 e = .recorded ↔ e.scope check_578ea3df8164_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_578ea3df8164_31 e = .yes ∧ e.office check_578ea3df8164_31.handling = .yes ∧
      e.action check_578ea3df8164_31.handling = .yes :=
  recorded_iff check_578ea3df8164_31 e
example : tests check_578ea3df8164_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .differentStage, .differentStage, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第十一条（节选）　滏阳河城镇河段经统一治理后，由建设单位将两岸绿地和公（游）园移交市和县（区）人民政府确定的有关单位统一管理和维护。
所列节点之后的承办核对
-/
def check_f146e5a771be_11 : Rule :=
  ⟨"滏阳河城镇河段经统一治理后", .later, "建设单位将两岸绿地和公（游）园移交市和县（区）人民政府确定的有关单位统一管理和维护"⟩
theorem rule_f146e5a771be_11 (e : Evidence) :
    review check_f146e5a771be_11 e = .recorded ↔ e.scope check_f146e5a771be_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f146e5a771be_11 e = .yes ∧ e.office check_f146e5a771be_11.handling = .yes ∧
      e.action check_f146e5a771be_11.handling = .yes :=
  recorded_iff check_f146e5a771be_11 e
example : tests check_f146e5a771be_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
