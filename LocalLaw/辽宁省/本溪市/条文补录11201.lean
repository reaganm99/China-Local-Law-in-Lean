import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第八条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本规定第三章的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_d80fd827f5dc_8 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本规定第三章的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_d80fd827f5dc_8 (e : Evidence) :
    review check_d80fd827f5dc_8 e = .inOrder ↔ e.scope check_d80fd827f5dc_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d80fd827f5dc_8.before = .yes ∧ requiredOutcome check_d80fd827f5dc_8 e = .yes ∧
      e.secondRecorded check_d80fd827f5dc_8.next = .yes ∧ ∃ i j, e.position check_d80fd827f5dc_8.before = some i ∧
        e.position check_d80fd827f5dc_8.next = some j ∧ i < j :=
  order_iff check_d80fd827f5dc_8 e
example : tests check_d80fd827f5dc_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第二十六条（节选）　经依法验收合格后由各专业经营单位接收产权，并负责日常管理和维修。
经准许或通过后的事项时序
-/
def check_aebbb4524b01_26 : Rule :=
  ⟨"经依法验收合格后", .positive, "由各专业经营单位接收产权，并负责日常管理和维修"⟩
theorem rule_aebbb4524b01_26 (e : Evidence) :
    review check_aebbb4524b01_26 e = .inOrder ↔ e.scope check_aebbb4524b01_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_aebbb4524b01_26.before = .yes ∧ requiredOutcome check_aebbb4524b01_26 e = .yes ∧
      e.secondRecorded check_aebbb4524b01_26.next = .yes ∧ ∃ i j, e.position check_aebbb4524b01_26.before = some i ∧
        e.position check_aebbb4524b01_26.next = some j ∧ i < j :=
  order_iff check_aebbb4524b01_26 e
example : tests check_aebbb4524b01_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第七条（节选）　市、县（区）住房和城乡建设部门应当会同有关部门，依据国民经济和社会发展规划、国土空间总体规划等，组织编制本市生活垃圾分类专项规划，经批准后实施。
经准许或通过后的事项时序
-/
def check_b347e2929cd9_7 : Rule :=
  ⟨"市、县（区）住房和城乡建设部门应当会同有关部门，依据国民经济和社会发展规划、国土空间总体规划等，组织编制本市生活垃圾分类专项规划，经批准后", .positive, "实施"⟩
theorem rule_b347e2929cd9_7 (e : Evidence) :
    review check_b347e2929cd9_7 e = .inOrder ↔ e.scope check_b347e2929cd9_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_b347e2929cd9_7.before = .yes ∧ requiredOutcome check_b347e2929cd9_7 e = .yes ∧
      e.secondRecorded check_b347e2929cd9_7.next = .yes ∧ ∃ i j, e.position check_b347e2929cd9_7.before = some i ∧
        e.position check_b347e2929cd9_7.next = some j ∧ i < j :=
  order_iff check_b347e2929cd9_7 e
example : tests check_b347e2929cd9_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第二十六条（节选）　本溪湖工业遗产群所有权人、使用人在征得本溪湖工业遗产群保护管理机构同意后，可以在本溪湖工业遗产群内进行体育赛事、大型游乐、影视拍摄、公益演出等其他不影响景观和生态环境的活动。
经准许或通过后的事项时序
-/
def check_316188302870_26 : Rule :=
  ⟨"本溪湖工业遗产群所有权人、使用人在征得本溪湖工业遗产群保护管理机构同意后", .positive, "，可以在本溪湖工业遗产群内进行体育赛事、大型游乐、影视拍摄、公益演出等其他不影响景观和生态环境的活动"⟩
theorem rule_316188302870_26 (e : Evidence) :
    review check_316188302870_26 e = .inOrder ↔ e.scope check_316188302870_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_316188302870_26.before = .yes ∧ requiredOutcome check_316188302870_26 e = .yes ∧
      e.secondRecorded check_316188302870_26.next = .yes ∧ ∃ i j, e.position check_316188302870_26.before = some i ∧
        e.position check_316188302870_26.next = some j ∧ i < j :=
  order_iff check_316188302870_26 e
example : tests check_316188302870_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
