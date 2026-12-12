import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第四十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和县（市）、区人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_c00845561029_49 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和县（市）、区人民代表大会常务委员会，", .permission, none, "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_c00845561029_49 (e : Evidence) (c : Claim) :
    review check_c00845561029_49 e c = .matched ↔ matchesRule check_c00845561029_49 e c :=
  matches_iff check_c00845561029_49 e c
example : tests check_c00845561029_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第二十七条（节选）　商品房交付使用后，买受人认为主体结构质量不合格的，可以向工程质量监督单位申请重新核验。
可选程序对象核对
-/
def check_5ff23682b654_27 : Rule := ⟨"商品房交付使用后，买受人认为主体结构质量不合格的，", .permission, none, "工程质量监督单位", "申请", "重新核验"⟩
theorem rule_5ff23682b654_27 (e : Evidence) (c : Claim) :
    review check_5ff23682b654_27 e c = .matched ↔ matchesRule check_5ff23682b654_27 e c :=
  matches_iff check_5ff23682b654_27 e c
example : tests check_5ff23682b654_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
