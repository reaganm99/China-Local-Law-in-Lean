import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第十七条（节选）　当事人可以委托代理人申请不动产登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_17 : Rule :=
  ⟨"当事人", "当事人", "", "委托代理人申请不动产登记", .choice⟩
theorem rule_4b6702646b86_17 (e : Evidence) :
    review check_4b6702646b86_17 e = outcome check_4b6702646b86_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_17.context = .yes ∧ e.party check_4b6702646b86_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_17.action = .yes ∧ qualification check_4b6702646b86_17 e = .yes :=
  review_iff check_4b6702646b86_17 e
example : tests check_4b6702646b86_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第二十七条（节选）　对可能存在权属争议，或者可能涉及他人利害关系的登记申请，不动产登记机构可以向申请人、利害关系人或者有关单位进行调查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_27 : Rule :=
  ⟨"对可能存在权属争议，或者可能涉及他人利害关系的登记申请", "不动产登记机构", "", "向申请人、利害关系人或者有关单位进行调查", .choice⟩
theorem rule_4b6702646b86_27 (e : Evidence) :
    review check_4b6702646b86_27 e = outcome check_4b6702646b86_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_27.context = .yes ∧ e.party check_4b6702646b86_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_27.action = .yes ∧ qualification check_4b6702646b86_27 e = .yes :=
  review_iff check_4b6702646b86_27 e
example : tests check_4b6702646b86_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三十八条（节选）　依法取得建设用地使用权的，可以单独申请建设用地使用权登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_38 : Rule :=
  ⟨"依法取得建设用地使用权的，", "本分句依上下文确定的适用主体", "", "单独申请建设用地使用权登记", .choice⟩
theorem rule_4b6702646b86_38 (e : Evidence) :
    review check_4b6702646b86_38 e = outcome check_4b6702646b86_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_38.context = .yes ∧ e.party check_4b6702646b86_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_38.action = .yes ∧ qualification check_4b6702646b86_38 e = .yes :=
  review_iff check_4b6702646b86_38 e
example : tests check_4b6702646b86_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十一条（节选）　建设用地使用权可以在土地的地表、地上或者地下分别设立、分别登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_41 : Rule :=
  ⟨"建设用地使用权", "本分句依上下文确定的适用主体", "", "在土地的地表、地上或者地下分别设立、分别登记", .choice⟩
theorem rule_4b6702646b86_41 (e : Evidence) :
    review check_4b6702646b86_41 e = outcome check_4b6702646b86_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_41.context = .yes ∧ e.party check_4b6702646b86_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_41.action = .yes ∧ qualification check_4b6702646b86_41 e = .yes :=
  review_iff check_4b6702646b86_41 e
example : tests check_4b6702646b86_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十二条（节选）　公路、铁路的构筑物和桥梁等，可以进行不动产登记，在不动产登记簿中注明。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_42 : Rule :=
  ⟨"公路、铁路的构筑物和桥梁等，", "本分句依上下文确定的适用主体", "", "进行不动产登记，在不动产登记簿中注明", .choice⟩
theorem rule_4b6702646b86_42 (e : Evidence) :
    review check_4b6702646b86_42 e = outcome check_4b6702646b86_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_42.context = .yes ∧ e.party check_4b6702646b86_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_42.action = .yes ∧ qualification check_4b6702646b86_42 e = .yes :=
  review_iff check_4b6702646b86_42 e
example : tests check_4b6702646b86_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十五条（节选）　依法取得宅基地使用权，可以单独申请宅基地使用权登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_45 : Rule :=
  ⟨"依法取得宅基地使用权，", "本分句依上下文确定的适用主体", "", "单独申请宅基地使用权登记", .choice⟩
theorem rule_4b6702646b86_45 (e : Evidence) :
    review check_4b6702646b86_45 e = outcome check_4b6702646b86_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_45.context = .yes ∧ e.party check_4b6702646b86_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_45.action = .yes ∧ qualification check_4b6702646b86_45 e = .yes :=
  review_iff check_4b6702646b86_45 e
example : tests check_4b6702646b86_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第四十九条（节选）　非本集体经济组织成员或者已拥有一处宅基地的本集体经济组织成员，因继承宅基地上的房屋申请登记的，不动产登记机构应当在不动产登记簿和不动产权证书附记栏中注明房屋来源为继承。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_49 : Rule :=
  ⟨"非本集体经济组织成员或者已拥有一处宅基地的本集体经济组织成员，因继承宅基地上的房屋申请登记的", "不动产登记机构", "", "在不动产登记簿和不动产权证书附记栏中注明房屋来源为继承", .duty⟩
theorem rule_4b6702646b86_49 (e : Evidence) :
    review check_4b6702646b86_49 e = outcome check_4b6702646b86_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_49.context = .yes ∧ e.party check_4b6702646b86_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_49.action = .yes ∧ qualification check_4b6702646b86_49 e = .yes :=
  review_iff check_4b6702646b86_49 e
example : tests check_4b6702646b86_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十条（节选）　以家庭承包方式承包农民集体所有的耕地、林地、草地、水域、滩涂以及荒山、荒沟、荒丘、荒滩等农村土地，或者国家所有依法由农民集体使用的农用地，从事种植业、林业、畜牧业、渔业等农业生产的，可以申请土地承包经营权登记；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_50 : Rule :=
  ⟨"以家庭承包方式承包农民集体所有的耕地、林地、草地、水域、滩涂以及荒山、荒沟、荒丘、荒滩等农村土地，或者国家所有依法由农民集体使用的农用地，从事种植业、林业、畜牧业、渔业等农业生产的，", "本分句依上下文确定的适用主体", "", "申请土地承包经营权登记", .choice⟩
theorem rule_4b6702646b86_50 (e : Evidence) :
    review check_4b6702646b86_50 e = outcome check_4b6702646b86_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_50.context = .yes ∧ e.party check_4b6702646b86_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_50.action = .yes ∧ qualification check_4b6702646b86_50 e = .yes :=
  review_iff check_4b6702646b86_50 e
example : tests check_4b6702646b86_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十二条（节选）　因土地承包经营权人姓名或者名称，承包土地的名称、坐落、面积，承包期限，土地用途，森林和林木的种类变化等情形，承包方申请变更登记的，应当提供不动产权属证书和其他证明发生变更的材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_52 : Rule :=
  ⟨"因土地承包经营权人姓名或者名称，承包土地的名称、坐落、面积，承包期限，土地用途，森林和林木的种类变化等情形，承包方申请变更登记的，", "本分句依上下文确定的适用主体", "", "提供不动产权属证书和其他证明发生变更的材料", .duty⟩
theorem rule_4b6702646b86_52 (e : Evidence) :
    review check_4b6702646b86_52 e = outcome check_4b6702646b86_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_52.context = .yes ∧ e.party check_4b6702646b86_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_52.action = .yes ∧ qualification check_4b6702646b86_52 e = .yes :=
  review_iff check_4b6702646b86_52 e
example : tests check_4b6702646b86_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十三条（节选）　因互换、转让、家庭关系或者婚姻关系变化等原因致使土地承包经营权发生变化的，当事人申请土地承包经营权转移登记的，应当提供不动产权属证书、互换协议或者转让合同等材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_53 : Rule :=
  ⟨"因互换、转让、家庭关系或者婚姻关系变化等原因致使土地承包经营权发生变化的，当事人申请土地承包经营权转移登记的，", "本分句依上下文确定的适用主体", "", "提供不动产权属证书、互换协议或者转让合同等材料", .duty⟩
theorem rule_4b6702646b86_53 (e : Evidence) :
    review check_4b6702646b86_53 e = outcome check_4b6702646b86_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_53.context = .yes ∧ e.party check_4b6702646b86_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_53.action = .yes ∧ qualification check_4b6702646b86_53 e = .yes :=
  review_iff check_4b6702646b86_53 e
example : tests check_4b6702646b86_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十五条（节选）　通过承包地流转取得流转期限为五年以上的土地经营权，以及通过招标、拍卖、公开协商等方式取得不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地的土地经营权的，当事人可以依法申请土地经营权登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_55 : Rule :=
  ⟨"通过承包地流转取得流转期限为五年以上的土地经营权，以及通过招标、拍卖、公开协商等方式取得不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地的土地经营权的", "当事人", "依法", "申请土地经营权登记", .choice⟩
theorem rule_4b6702646b86_55 (e : Evidence) :
    review check_4b6702646b86_55 e = outcome check_4b6702646b86_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_55.context = .yes ∧ e.party check_4b6702646b86_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_55.action = .yes ∧ qualification check_4b6702646b86_55 e = .yes :=
  review_iff check_4b6702646b86_55 e
example : tests check_4b6702646b86_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十八条（节选）　依法取得的海域使用权，可以单独申请海域使用权登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_58 : Rule :=
  ⟨"依法取得的海域使用权，", "本分句依上下文确定的适用主体", "", "单独申请海域使用权登记", .choice⟩
theorem rule_4b6702646b86_58 (e : Evidence) :
    review check_4b6702646b86_58 e = outcome check_4b6702646b86_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_58.context = .yes ∧ e.party check_4b6702646b86_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_58.action = .yes ∧ qualification check_4b6702646b86_58 e = .yes :=
  review_iff check_4b6702646b86_58 e
example : tests check_4b6702646b86_58 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十条（节选）　申请海域使用权首次登记的，应当提交项目用海批准文件或者海域使用权出让合同、宗海图以及界址点坐标、海域使用金缴纳或者减免凭证等材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_60 : Rule :=
  ⟨"申请海域使用权首次登记的，", "本分句依上下文确定的适用主体", "", "提交项目用海批准文件或者海域使用权出让合同、宗海图以及界址点坐标、海域使用金缴纳或者减免凭证等材料", .duty⟩
theorem rule_4b6702646b86_60 (e : Evidence) :
    review check_4b6702646b86_60 e = outcome check_4b6702646b86_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_60.context = .yes ∧ e.party check_4b6702646b86_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_60.action = .yes ∧ qualification check_4b6702646b86_60 e = .yes :=
  review_iff check_4b6702646b86_60 e
example : tests check_4b6702646b86_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十一条（节选）　因海域使用权人姓名或者名称，海域坐落、名称，海域使用位置、面积、期限改变，共有性质变更以及使用权续期等情形，申请海域使用权变更登记的，申请人应当提供不动产权属证书、海域使用权变更的文件等材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_61 : Rule :=
  ⟨"因海域使用权人姓名或者名称，海域坐落、名称，海域使用位置、面积、期限改变，共有性质变更以及使用权续期等情形，申请海域使用权变更登记的", "申请人", "", "提供不动产权属证书、海域使用权变更的文件等材料", .duty⟩
theorem rule_4b6702646b86_61 (e : Evidence) :
    review check_4b6702646b86_61 e = outcome check_4b6702646b86_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_61.context = .yes ∧ e.party check_4b6702646b86_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_61.action = .yes ∧ qualification check_4b6702646b86_61 e = .yes :=
  review_iff check_4b6702646b86_61 e
example : tests check_4b6702646b86_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十四条（节选）　地役权设立后，办理首次登记前发生变更、转移的，当事人应当提交相关材料，就已经变更或者转移的地役权，直接申请首次登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_64 : Rule :=
  ⟨"地役权设立后，办理首次登记前发生变更、转移的", "当事人", "", "提交相关材料，就已经变更或者转移的地役权，直接申请首次登记", .duty⟩
theorem rule_4b6702646b86_64 (e : Evidence) :
    review check_4b6702646b86_64 e = outcome check_4b6702646b86_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_64.context = .yes ∧ e.party check_4b6702646b86_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_64.action = .yes ∧ qualification check_4b6702646b86_64 e = .yes :=
  review_iff check_4b6702646b86_64 e
example : tests check_4b6702646b86_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十五条（节选）　申请地役权变更、转移、注销登记的，当事人应当提供不动产登记证明或者他项权利证书和地役权发生变更、转移或者消灭的证明等材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_65 : Rule :=
  ⟨"申请地役权变更、转移、注销登记的", "当事人", "", "提供不动产登记证明或者他项权利证书和地役权发生变更、转移或者消灭的证明等材料", .duty⟩
theorem rule_4b6702646b86_65 (e : Evidence) :
    review check_4b6702646b86_65 e = outcome check_4b6702646b86_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_65.context = .yes ∧ e.party check_4b6702646b86_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_65.action = .yes ∧ qualification check_4b6702646b86_65 e = .yes :=
  review_iff check_4b6702646b86_65 e
example : tests check_4b6702646b86_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十六条（节选）　地役权登记，不动产登记机构应当将利用目的、利用方法、利用期限等登记事项分别记载于需役地和供役地登记簿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_66 : Rule :=
  ⟨"地役权登记", "不动产登记机构", "", "将利用目的、利用方法、利用期限等登记事项分别记载于需役地和供役地登记簿", .duty⟩
theorem rule_4b6702646b86_66 (e : Evidence) :
    review check_4b6702646b86_66 e = outcome check_4b6702646b86_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_66.context = .yes ∧ e.party check_4b6702646b86_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_66.action = .yes ∧ qualification check_4b6702646b86_66 e = .yes :=
  review_iff check_4b6702646b86_66 e
example : tests check_4b6702646b86_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十八条（节选）　依法以不动产设定抵押的，可以由当事人持不动产权属证书、抵押合同与主债权合同等材料，共同申请抵押权登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_68 : Rule :=
  ⟨"依法以不动产设定抵押的，", "本分句依上下文确定的适用主体", "", "由当事人持不动产权属证书、抵押合同与主债权合同等材料，共同申请抵押权登记", .choice⟩
theorem rule_4b6702646b86_68 (e : Evidence) :
    review check_4b6702646b86_68 e = outcome check_4b6702646b86_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_68.context = .yes ∧ e.party check_4b6702646b86_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_68.action = .yes ∧ qualification check_4b6702646b86_68 e = .yes :=
  review_iff check_4b6702646b86_68 e
example : tests check_4b6702646b86_68 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十九条（节选）　同一不动产上设立多个抵押权的，不动产登记机构应当按照受理时间的先后顺序办理登记，并依次记载于不动产登记簿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_69 : Rule :=
  ⟨"同一不动产上设立多个抵押权的", "不动产登记机构", "", "按照受理时间的先后顺序办理登记，并依次记载于不动产登记簿", .duty⟩
theorem rule_4b6702646b86_69 (e : Evidence) :
    review check_4b6702646b86_69 e = outcome check_4b6702646b86_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_69.context = .yes ∧ e.party check_4b6702646b86_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_69.action = .yes ∧ qualification check_4b6702646b86_69 e = .yes :=
  review_iff check_4b6702646b86_69 e
example : tests check_4b6702646b86_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十一条（节选）　因主债权转让导致抵押权转让的，抵押权人、债权受让人可以持不动产权属证书、主债权的转让协议、债权转让人已经通知债务人的材料等，申请抵押权转移登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_71 : Rule :=
  ⟨"因主债权转让导致抵押权转让的，抵押权人、债权受让人", "本分句依上下文确定的适用主体", "", "持不动产权属证书、主债权的转让协议、债权转让人已经通知债务人的材料等，申请抵押权转移登记", .choice⟩
theorem rule_4b6702646b86_71 (e : Evidence) :
    review check_4b6702646b86_71 e = outcome check_4b6702646b86_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_71.context = .yes ∧ e.party check_4b6702646b86_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_71.action = .yes ∧ qualification check_4b6702646b86_71 e = .yes :=
  review_iff check_4b6702646b86_71 e
example : tests check_4b6702646b86_71 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十二条（节选）　因主债权消灭、抵押权实现或者抵押权人放弃抵押权等情形，导致抵押权消灭的，当事人可以持不动产登记证明或者他项权利证书、抵押权消灭的材料等申请抵押权注销登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_72 : Rule :=
  ⟨"因主债权消灭、抵押权实现或者抵押权人放弃抵押权等情形，导致抵押权消灭的", "当事人", "", "持不动产登记证明或者他项权利证书、抵押权消灭的材料等申请抵押权注销登记", .choice⟩
theorem rule_4b6702646b86_72 (e : Evidence) :
    review check_4b6702646b86_72 e = outcome check_4b6702646b86_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_72.context = .yes ∧ e.party check_4b6702646b86_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_72.action = .yes ∧ qualification check_4b6702646b86_72 e = .yes :=
  review_iff check_4b6702646b86_72 e
example : tests check_4b6702646b86_72 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十四条（节选）　已设定抵押的不动产转让的，可以同时申请抵押权注销、不动产转移登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_74 : Rule :=
  ⟨"已设定抵押的不动产转让的，", "本分句依上下文确定的适用主体", "", "同时申请抵押权注销、不动产转移登记", .choice⟩
theorem rule_4b6702646b86_74 (e : Evidence) :
    review check_4b6702646b86_74 e = outcome check_4b6702646b86_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_74.context = .yes ∧ e.party check_4b6702646b86_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_74.action = .yes ∧ qualification check_4b6702646b86_74 e = .yes :=
  review_iff check_4b6702646b86_74 e
example : tests check_4b6702646b86_74 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十五条（节选）　设立最高额抵押权的，当事人应当持不动产权属证书、最高额抵押合同与一定期间内将要连续发生的债权的合同或者其他登记原因材料等，申请最高额抵押权首次登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_75 : Rule :=
  ⟨"设立最高额抵押权的", "当事人", "", "持不动产权属证书、最高额抵押合同与一定期间内将要连续发生的债权的合同或者其他登记原因材料等，申请最高额抵押权首次登记", .duty⟩
theorem rule_4b6702646b86_75 (e : Evidence) :
    review check_4b6702646b86_75 e = outcome check_4b6702646b86_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_75.context = .yes ∧ e.party check_4b6702646b86_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_75.action = .yes ∧ qualification check_4b6702646b86_75 e = .yes :=
  review_iff check_4b6702646b86_75 e
example : tests check_4b6702646b86_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十六条（节选）　因最高债权额、债权范围、债务履行期限、债权确定的期间发生变更申请最高额抵押权变更登记时，该变更对其他抵押权人产生不利影响的，当事人还应当提交其他抵押权人的书面同意材料与身份证明等材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_76 : Rule :=
  ⟨"因最高债权额、债权范围、债务履行期限、债权确定的期间发生变更申请最高额抵押权变更登记时，该变更对其他抵押权人产生不利影响的，当事人还", "本分句依上下文确定的适用主体", "", "提交其他抵押权人的书面同意材料与身份证明等材料", .duty⟩
theorem rule_4b6702646b86_76 (e : Evidence) :
    review check_4b6702646b86_76 e = outcome check_4b6702646b86_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_76.context = .yes ∧ e.party check_4b6702646b86_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_76.action = .yes ∧ qualification check_4b6702646b86_76 e = .yes :=
  review_iff check_4b6702646b86_76 e
example : tests check_4b6702646b86_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十九条（节选）　以建设用地使用权以及全部或者部分在建建筑物设定抵押的，应当一并申请建设用地使用权以及在建建筑物抵押权的首次登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_79 : Rule :=
  ⟨"以建设用地使用权以及全部或者部分在建建筑物设定抵押的，", "本分句依上下文确定的适用主体", "", "一并申请建设用地使用权以及在建建筑物抵押权的首次登记", .duty⟩
theorem rule_4b6702646b86_79 (e : Evidence) :
    review check_4b6702646b86_79 e = outcome check_4b6702646b86_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_79.context = .yes ∧ e.party check_4b6702646b86_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_79.action = .yes ∧ qualification check_4b6702646b86_79 e = .yes :=
  review_iff check_4b6702646b86_79 e
example : tests check_4b6702646b86_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十一条（节选）　因商品房等不动产预售，不动产买卖、抵押，以预购商品房设定抵押权等情形，当事人可以按照约定申请预告登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_81 : Rule :=
  ⟨"因商品房等不动产预售，不动产买卖、抵押，以预购商品房设定抵押权等情形", "当事人", "", "按照约定申请预告登记", .choice⟩
theorem rule_4b6702646b86_81 (e : Evidence) :
    review check_4b6702646b86_81 e = outcome check_4b6702646b86_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_81.context = .yes ∧ e.party check_4b6702646b86_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_81.action = .yes ∧ qualification check_4b6702646b86_81 e = .yes :=
  review_iff check_4b6702646b86_81 e
example : tests check_4b6702646b86_81 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十二条（节选）　申请预告登记的商品房已经办理在建建筑物或者建设用地使用权抵押登记的，当事人应当一并申请抵押权注销登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_82 : Rule :=
  ⟨"申请预告登记的商品房已经办理在建建筑物或者建设用地使用权抵押登记的", "当事人", "", "一并申请抵押权注销登记", .duty⟩
theorem rule_4b6702646b86_82 (e : Evidence) :
    review check_4b6702646b86_82 e = outcome check_4b6702646b86_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_82.context = .yes ∧ e.party check_4b6702646b86_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_82.action = .yes ∧ qualification check_4b6702646b86_82 e = .yes :=
  review_iff check_4b6702646b86_82 e
example : tests check_4b6702646b86_82 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十三条（节选）　预购商品房办理房屋所有权登记后，当事人应当申请将预购商品房抵押预告登记转为商品房抵押权首次登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_83 : Rule :=
  ⟨"预购商品房办理房屋所有权登记后", "当事人", "", "申请将预购商品房抵押预告登记转为商品房抵押权首次登记", .duty⟩
theorem rule_4b6702646b86_83 (e : Evidence) :
    review check_4b6702646b86_83 e = outcome check_4b6702646b86_83.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_83.context = .yes ∧ e.party check_4b6702646b86_83.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_83.action = .yes ∧ qualification check_4b6702646b86_83 e = .yes :=
  review_iff check_4b6702646b86_83 e
example : tests check_4b6702646b86_83 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十四条（节选）　预告登记未到期，出现权利人放弃预告登记、债权消灭等情形，当事人可以持相应证明材料申请注销预告登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_84 : Rule :=
  ⟨"预告登记未到期，出现权利人放弃预告登记、债权消灭等情形", "当事人", "", "持相应证明材料申请注销预告登记", .choice⟩
theorem rule_4b6702646b86_84 (e : Evidence) :
    review check_4b6702646b86_84 e = outcome check_4b6702646b86_84.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_84.context = .yes ∧ e.party check_4b6702646b86_84.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_84.action = .yes ∧ qualification check_4b6702646b86_84 e = .yes :=
  review_iff check_4b6702646b86_84 e
example : tests check_4b6702646b86_84 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九十二条（节选）　两个以上人民法院查封同一不动产的，不动产登记机构应当为先送达协助执行通知书的人民法院办理查封登记，对后送达协助执行通知书的人民法院办理轮候查封登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_92 : Rule :=
  ⟨"两个以上人民法院查封同一不动产的", "不动产登记机构", "", "为先送达协助执行通知书的人民法院办理查封登记，对后送达协助执行通知书的人民法院办理轮候查封登记", .duty⟩
theorem rule_4b6702646b86_92 (e : Evidence) :
    review check_4b6702646b86_92 e = outcome check_4b6702646b86_92.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_92.context = .yes ∧ e.party check_4b6702646b86_92.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_92.action = .yes ∧ qualification check_4b6702646b86_92 e = .yes :=
  review_iff check_4b6702646b86_92 e
example : tests check_4b6702646b86_92 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九十三条（节选）　查封期间，人民法院解除查封的，不动产登记机构应当及时根据人民法院协助执行通知书注销查封登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_93 : Rule :=
  ⟨"查封期间，人民法院解除查封的", "不动产登记机构", "及时", "根据人民法院协助执行通知书注销查封登记", .duty⟩
theorem rule_4b6702646b86_93 (e : Evidence) :
    review check_4b6702646b86_93 e = outcome check_4b6702646b86_93.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_93.context = .yes ∧ e.party check_4b6702646b86_93.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_93.action = .yes ∧ qualification check_4b6702646b86_93 e = .yes :=
  review_iff check_4b6702646b86_93 e
example : tests check_4b6702646b86_93 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百条（节选）　因不动产买卖、互换、赠与、租赁、抵押，或者因不动产存在民事纠纷且已经提起诉讼、仲裁等情况而构成利害关系的利害关系人可以申请查询、复制有利害关系的不动产登记结果。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_100 : Rule :=
  ⟨"因不动产买卖、互换、赠与、租赁、抵押，或者因不动产存在民事纠纷且已经提起诉讼、仲裁等情况而构成利害关系的利害关系人", "本分句依上下文确定的适用主体", "", "申请查询、复制有利害关系的不动产登记结果", .choice⟩
theorem rule_4b6702646b86_100 (e : Evidence) :
    review check_4b6702646b86_100 e = outcome check_4b6702646b86_100.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_100.context = .yes ∧ e.party check_4b6702646b86_100.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_100.action = .yes ∧ qualification check_4b6702646b86_100 e = .yes :=
  review_iff check_4b6702646b86_100 e
example : tests check_4b6702646b86_100 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百零一条（节选）　监察委员会、人民法院、人民检察院、公安机关、国家安全机关等可以依法查询、复制与调查和处理事项有关的不动产登记资料。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b6702646b86_101 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院、公安机关、国家安全机关等", "本分句依上下文确定的适用主体", "依法", "查询、复制与调查和处理事项有关的不动产登记资料", .choice⟩
theorem rule_4b6702646b86_101 (e : Evidence) :
    review check_4b6702646b86_101 e = outcome check_4b6702646b86_101.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b6702646b86_101.context = .yes ∧ e.party check_4b6702646b86_101.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b6702646b86_101.action = .yes ∧ qualification check_4b6702646b86_101 e = .yes :=
  review_iff check_4b6702646b86_101 e
example : tests check_4b6702646b86_101 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第三条（节选）　发展中医药事业，应当遵循中医药发展规律，传承精华、守正创新，坚持中西医并重、中西药并用，促进中医药和西医药相互补充、协调发展；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5961234a58_3 : Rule :=
  ⟨"发展中医药事业，", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，传承精华、守正创新，坚持中西医并重、中西药并用，促进中医药和西医药相互补充、协调发展", .duty⟩
theorem rule_ce5961234a58_3 (e : Evidence) :
    review check_ce5961234a58_3 e = outcome check_ce5961234a58_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_3.context = .yes ∧ e.party check_ce5961234a58_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_3.action = .yes ∧ qualification check_ce5961234a58_3 e = .yes :=
  review_iff check_ce5961234a58_3 e
example : tests check_ce5961234a58_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第九条（节选）　社区卫生服务中心、乡镇卫生院应当设置中医药科室，并提供中药饮片等中医药服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5961234a58_9 : Rule :=
  ⟨"社区卫生服务中心、乡镇卫生院", "本分句依上下文确定的适用主体", "", "设置中医药科室，并提供中药饮片等中医药服务", .duty⟩
theorem rule_ce5961234a58_9 (e : Evidence) :
    review check_ce5961234a58_9 e = outcome check_ce5961234a58_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_9.context = .yes ∧ e.party check_ce5961234a58_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_9.action = .yes ∧ qualification check_ce5961234a58_9 e = .yes :=
  review_iff check_ce5961234a58_9 e
example : tests check_ce5961234a58_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第十六条（节选）　开展中医医疗活动的人员，应当依法取得中医医师资格，并进行执业注册。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5961234a58_16 : Rule :=
  ⟨"开展中医医疗活动的人员，", "本分句依上下文确定的适用主体", "依法", "取得中医医师资格，并进行执业注册", .duty⟩
theorem rule_ce5961234a58_16 (e : Evidence) :
    review check_ce5961234a58_16 e = outcome check_ce5961234a58_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_16.context = .yes ∧ e.party check_ce5961234a58_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_16.action = .yes ∧ qualification check_ce5961234a58_16 e = .yes :=
  review_iff check_ce5961234a58_16 e
example : tests check_ce5961234a58_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第十八条（节选）　经考核取得医师资格的中医（专长）医师，应当在注册的执业范围内开展中医医疗活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5961234a58_18 : Rule :=
  ⟨"经考核取得医师资格的中医（专长）医师，", "本分句依上下文确定的适用主体", "", "在注册的执业范围内开展中医医疗活动", .duty⟩
theorem rule_ce5961234a58_18 (e : Evidence) :
    review check_ce5961234a58_18 e = outcome check_ce5961234a58_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_18.context = .yes ∧ e.party check_ce5961234a58_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_18.action = .yes ∧ qualification check_ce5961234a58_18 e = .yes :=
  review_iff check_ce5961234a58_18 e
example : tests check_ce5961234a58_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第三十四条（节选）　有条件的地方应当支持中医药产业集群发展，支持中医药企业形成核心品牌，扶持拥有知识产权或者列入中药保护目录的品种生产，推进中医药企业兼并重组，优化资源整合，提高竞争力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5961234a58_34 : Rule :=
  ⟨"有条件的地方", "本分句依上下文确定的适用主体", "", "支持中医药产业集群发展，支持中医药企业形成核心品牌，扶持拥有知识产权或者列入中药保护目录的品种生产，推进中医药企业兼并重组，优化资源整合，提高竞争力", .duty⟩
theorem rule_ce5961234a58_34 (e : Evidence) :
    review check_ce5961234a58_34 e = outcome check_ce5961234a58_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_34.context = .yes ∧ e.party check_ce5961234a58_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_34.action = .yes ∧ qualification check_ce5961234a58_34 e = .yes :=
  review_iff check_ce5961234a58_34 e
example : tests check_ce5961234a58_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第三十六条（节选）　医疗机构炮制中药饮片，应当符合国家药品标准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5961234a58_36 : Rule :=
  ⟨"医疗机构炮制中药饮片，", "本分句依上下文确定的适用主体", "", "符合国家药品标准", .duty⟩
theorem rule_ce5961234a58_36 (e : Evidence) :
    review check_ce5961234a58_36 e = outcome check_ce5961234a58_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_36.context = .yes ∧ e.party check_ce5961234a58_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_36.action = .yes ∧ qualification check_ce5961234a58_36 e = .yes :=
  review_iff check_ce5961234a58_36 e
example : tests check_ce5961234a58_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第四十六条（节选）　省和设区的市人民政府应当将中医药科研纳入科学技术发展规划，制定中医药科学研究和技术开发计划，设立中医药科技发展专项，加大中医药科学技术投入，支持开展中医药科学研究，健全完善符合中医药特点的科学技术创新体系，促进中医药理论和技术方法的传承创新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5961234a58_46 : Rule :=
  ⟨"省和设区的市人民政府", "省和设区的市人民政府", "", "将中医药科研纳入科学技术发展规划，制定中医药科学研究和技术开发计划，设立中医药科技发展专项，加大中医药科学技术投入，支持开展中医药科学研究，健全完善符合中医药特点的科学技术创新体系，促进中医药理论和技术方法的传承创新", .duty⟩
theorem rule_ce5961234a58_46 (e : Evidence) :
    review check_ce5961234a58_46 e = outcome check_ce5961234a58_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5961234a58_46.context = .yes ∧ e.party check_ce5961234a58_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5961234a58_46.action = .yes ∧ qualification check_ce5961234a58_46 e = .yes :=
  review_iff check_ce5961234a58_46 e
example : tests check_ce5961234a58_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第五条（节选）　处理学生伤害事故，应当遵循依法、公正、合理、及时的原则，做到事实清楚、定性准确、责任明确。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14effadbe613_5 : Rule :=
  ⟨"处理学生伤害事故，", "本分句依上下文确定的适用主体", "", "遵循依法、公正、合理、及时的原则，做到事实清楚、定性准确、责任明确", .duty⟩
theorem rule_14effadbe613_5 (e : Evidence) :
    review check_14effadbe613_5 e = outcome check_14effadbe613_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_14effadbe613_5.context = .yes ∧ e.party check_14effadbe613_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14effadbe613_5.action = .yes ∧ qualification check_14effadbe613_5 e = .yes :=
  review_iff check_14effadbe613_5 e
example : tests check_14effadbe613_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第十六条（节选）　学校教职员工在组织学生参加教育教学活动时，应当根据学生的年龄、认知能力和身心特点，进行安全教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14effadbe613_16 : Rule :=
  ⟨"学校教职员工在组织学生参加教育教学活动时，", "本分句依上下文确定的适用主体", "", "根据学生的年龄、认知能力和身心特点，进行安全教育", .duty⟩
theorem rule_14effadbe613_16 (e : Evidence) :
    review check_14effadbe613_16 e = outcome check_14effadbe613_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_14effadbe613_16.context = .yes ∧ e.party check_14effadbe613_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14effadbe613_16.action = .yes ∧ qualification check_14effadbe613_16 e = .yes :=
  review_iff check_14effadbe613_16 e
example : tests check_14effadbe613_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三十九条（节选）　幼儿园中的儿童以及少年宫等校外教育机构中的中小学生的人身伤害事故的预防与处理，可以参照本条例执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14effadbe613_39 : Rule :=
  ⟨"幼儿园中的儿童以及少年宫等校外教育机构中的中小学生的人身伤害事故的预防与处理，", "本分句依上下文确定的适用主体", "", "参照本条例执行", .choice⟩
theorem rule_14effadbe613_39 (e : Evidence) :
    review check_14effadbe613_39 e = outcome check_14effadbe613_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_14effadbe613_39.context = .yes ∧ e.party check_14effadbe613_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14effadbe613_39.action = .yes ∧ qualification check_14effadbe613_39 e = .yes :=
  review_iff check_14effadbe613_39 e
example : tests check_14effadbe613_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第十九条（节选）　县级以上地方人民政府应当加强农业知识产权保护，推进生物种业、智慧农业、设施农业、农产品加工、绿色农业投入品等领域创新，建设现代农业产业技术体系，推动农业农村创新驱动发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5137605e8517_19 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "加强农业知识产权保护，推进生物种业、智慧农业、设施农业、农产品加工、绿色农业投入品等领域创新，建设现代农业产业技术体系，推动农业农村创新驱动发展", .duty⟩
theorem rule_5137605e8517_19 (e : Evidence) :
    review check_5137605e8517_19 e = outcome check_5137605e8517_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5137605e8517_19.context = .yes ∧ e.party check_5137605e8517_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5137605e8517_19.action = .yes ∧ qualification check_5137605e8517_19 e = .yes :=
  review_iff check_5137605e8517_19 e
example : tests check_5137605e8517_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第五十一条（节选）　纳入农村公路规划的乡道、村道建设工程质量和安全生产的监督管理程序和措施，可以根据其规模、功能、技术复杂程度等因素合并或者简化，具体办法由省人民政府制定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b3bd28c1598_51 : Rule :=
  ⟨"纳入农村公路规划的乡道、村道建设工程质量和安全生产的监督管理程序和措施，", "本分句依上下文确定的适用主体", "", "根据其规模、功能、技术复杂程度等因素合并或者简化，具体办法由省人民政府制定", .choice⟩
theorem rule_9b3bd28c1598_51 (e : Evidence) :
    review check_9b3bd28c1598_51 e = outcome check_9b3bd28c1598_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b3bd28c1598_51.context = .yes ∧ e.party check_9b3bd28c1598_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b3bd28c1598_51.action = .yes ∧ qualification check_9b3bd28c1598_51 e = .yes :=
  review_iff check_9b3bd28c1598_51 e
example : tests check_9b3bd28c1598_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第十一条（节选）　发展改革、卫生健康、公安、人力资源和社会保障、民政、教育、统计、医疗保障等部门，应当相互提供有关人口数据，实行信息资源共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb2e8e50a99c_11 : Rule :=
  ⟨"发展改革、卫生健康、公安、人力资源和社会保障、民政、教育、统计、医疗保障等部门，", "本分句依上下文确定的适用主体", "", "相互提供有关人口数据，实行信息资源共享", .duty⟩
theorem rule_eb2e8e50a99c_11 (e : Evidence) :
    review check_eb2e8e50a99c_11 e = outcome check_eb2e8e50a99c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb2e8e50a99c_11.context = .yes ∧ e.party check_eb2e8e50a99c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb2e8e50a99c_11.action = .yes ∧ qualification check_eb2e8e50a99c_11 e = .yes :=
  review_iff check_eb2e8e50a99c_11 e
example : tests check_eb2e8e50a99c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三十四条（节选）　地方各级人民政府对实行计划生育的夫妻或者家庭，在发展经济、扶贫以及独生子女入托、入园、入学、医疗、安排宅基地等方面制定的奖励、优惠规定，有关单位应当执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb2e8e50a99c_34 : Rule :=
  ⟨"地方各级人民政府对实行计划生育的夫妻或者家庭，在发展经济、扶贫以及独生子女入托、入园、入学、医疗、安排宅基地等方面制定的奖励、优惠规定", "有关单位", "", "执行", .duty⟩
theorem rule_eb2e8e50a99c_34 (e : Evidence) :
    review check_eb2e8e50a99c_34 e = outcome check_eb2e8e50a99c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb2e8e50a99c_34.context = .yes ∧ e.party check_eb2e8e50a99c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb2e8e50a99c_34.action = .yes ∧ qualification check_eb2e8e50a99c_34 e = .yes :=
  review_iff check_eb2e8e50a99c_34 e
example : tests check_eb2e8e50a99c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第四十一条（节选）　设立人民调解委员会的单位和有人民调解工作室的基层人民法院、人民检察院、公安机关等单位，应当为人民调解委员会或者人民调解工作室开展工作提供必要的办公场所和工作条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ea037ef26d3_41 : Rule :=
  ⟨"设立人民调解委员会的单位和有人民调解工作室的基层人民法院、人民检察院、公安机关等单位，", "本分句依上下文确定的适用主体", "", "为人民调解委员会或者人民调解工作室开展工作提供必要的办公场所和工作条件", .duty⟩
theorem rule_1ea037ef26d3_41 (e : Evidence) :
    review check_1ea037ef26d3_41 e = outcome check_1ea037ef26d3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ea037ef26d3_41.context = .yes ∧ e.party check_1ea037ef26d3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ea037ef26d3_41.action = .yes ∧ qualification check_1ea037ef26d3_41 e = .yes :=
  review_iff check_1ea037ef26d3_41 e
example : tests check_1ea037ef26d3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第四十三条（节选）　人民调解员依法调解民间纠纷，受到非法干涉、打击报复或者人身安全受到威胁的，公安、司法行政等部门应当依法予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ea037ef26d3_43 : Rule :=
  ⟨"人民调解员依法调解民间纠纷，受到非法干涉、打击报复或者人身安全受到威胁的", "公安、司法行政等部门", "依法", "予以保护", .duty⟩
theorem rule_1ea037ef26d3_43 (e : Evidence) :
    review check_1ea037ef26d3_43 e = outcome check_1ea037ef26d3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ea037ef26d3_43.context = .yes ∧ e.party check_1ea037ef26d3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ea037ef26d3_43.action = .yes ∧ qualification check_1ea037ef26d3_43 e = .yes :=
  review_iff check_1ea037ef26d3_43 e
example : tests check_1ea037ef26d3_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第三条（节选）　单位内部治安保卫工作应当以人为本，贯彻预防为主、单位负责、突出重点、保障安全的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dfb792b14ae0_3 : Rule :=
  ⟨"单位内部治安保卫工作", "单位内部治安保卫工作", "", "以人为本，贯彻预防为主、单位负责、突出重点、保障安全的方针", .duty⟩
theorem rule_dfb792b14ae0_3 (e : Evidence) :
    review check_dfb792b14ae0_3 e = outcome check_dfb792b14ae0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfb792b14ae0_3.context = .yes ∧ e.party check_dfb792b14ae0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfb792b14ae0_3.action = .yes ∧ qualification check_dfb792b14ae0_3 e = .yes :=
  review_iff check_dfb792b14ae0_3 e
example : tests check_dfb792b14ae0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第十一条（节选）　单位制定的内部治安保卫制度不得与法律、法规、规章的规定相抵触。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dfb792b14ae0_11 : Rule :=
  ⟨"单位制定的内部治安保卫制度", "单位制定的内部治安保卫制度", "", "与法律、法规、规章的规定相抵触", .ban⟩
theorem rule_dfb792b14ae0_11 (e : Evidence) :
    review check_dfb792b14ae0_11 e = outcome check_dfb792b14ae0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfb792b14ae0_11.context = .yes ∧ e.party check_dfb792b14ae0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfb792b14ae0_11.action = .yes ∧ qualification check_dfb792b14ae0_11 e = .yes :=
  review_iff check_dfb792b14ae0_11 e
example : tests check_dfb792b14ae0_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第二十七条（节选）　企业工会与企业经营者因民主管理事项发生争议，双方应当协商解决；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae37a3ab3520_27 : Rule :=
  ⟨"企业工会与企业经营者因民主管理事项发生争议，双方", "本分句依上下文确定的适用主体", "", "协商解决", .duty⟩
theorem rule_ae37a3ab3520_27 (e : Evidence) :
    review check_ae37a3ab3520_27 e = outcome check_ae37a3ab3520_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae37a3ab3520_27.context = .yes ∧ e.party check_ae37a3ab3520_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae37a3ab3520_27.action = .yes ∧ qualification check_ae37a3ab3520_27 e = .yes :=
  review_iff check_ae37a3ab3520_27 e
example : tests check_ae37a3ab3520_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十九条（节选）　地方各级人民政府和有关部门应当推行以信用为基础的分级分类监管制度，完善信用评价机制和分类监管标准，开展风险监测预警，针对不同信用状况和风险程度的市场主体采取差异化监管措施，对信用较好、风险较低的市场主体减少抽查比例和频次；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db1269d466ad_59 : Rule :=
  ⟨"地方各级人民政府和有关部门", "地方各级人民政府和有关部门", "", "推行以信用为基础的分级分类监管制度，完善信用评价机制和分类监管标准，开展风险监测预警，针对不同信用状况和风险程度的市场主体采取差异化监管措施，对信用较好、风险较低的市场主体减少抽查比例和频次", .duty⟩
theorem rule_db1269d466ad_59 (e : Evidence) :
    review check_db1269d466ad_59 e = outcome check_db1269d466ad_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_db1269d466ad_59.context = .yes ∧ e.party check_db1269d466ad_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db1269d466ad_59.action = .yes ∧ qualification check_db1269d466ad_59 e = .yes :=
  review_iff check_db1269d466ad_59 e
example : tests check_db1269d466ad_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第四条（节选）　行政机关在办理政务服务事项（含行政权力事项和公共服务事项）过程中，应当运用数字化、信息化、智能化手段，优化办理流程，简化办理环节，减少申请材料，缩短办理时限，降低制度性交易成本，形成稳定、公正、透明、可预期的服务环境，最大程度方便企业、群众办事创业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f9882335c0b_4 : Rule :=
  ⟨"行政机关在办理政务服务事项（含行政权力事项和公共服务事项）过程中，", "本分句依上下文确定的适用主体", "", "运用数字化、信息化、智能化手段，优化办理流程，简化办理环节，减少申请材料，缩短办理时限，降低制度性交易成本，形成稳定、公正、透明、可预期的服务环境，最大程度方便企业、群众办事创业", .duty⟩
theorem rule_7f9882335c0b_4 (e : Evidence) :
    review check_7f9882335c0b_4 e = outcome check_7f9882335c0b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f9882335c0b_4.context = .yes ∧ e.party check_7f9882335c0b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f9882335c0b_4.action = .yes ∧ qualification check_7f9882335c0b_4 e = .yes :=
  review_iff check_7f9882335c0b_4 e
example : tests check_7f9882335c0b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第五十三条（节选）　重大自然灾害事件、公共卫生事件等突发事件应对期间，政务服务管理部门应当根据应对突发事件需要，及时在一体化在线政务服务平台和政务服务大厅，通过专栏办理、专窗服务方式，集中统一办理应对突发事件政务服务事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f9882335c0b_53 : Rule :=
  ⟨"重大自然灾害事件、公共卫生事件等突发事件应对期间", "政务服务管理部门", "", "根据应对突发事件需要，及时在一体化在线政务服务平台和政务服务大厅，通过专栏办理、专窗服务方式，集中统一办理应对突发事件政务服务事项", .duty⟩
theorem rule_7f9882335c0b_53 (e : Evidence) :
    review check_7f9882335c0b_53 e = outcome check_7f9882335c0b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f9882335c0b_53.context = .yes ∧ e.party check_7f9882335c0b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f9882335c0b_53.action = .yes ∧ qualification check_7f9882335c0b_53 e = .yes :=
  review_iff check_7f9882335c0b_53 e
example : tests check_7f9882335c0b_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第二十一条（节选）　利用财政性资金设立的研究开发机构、高等学校等单位应当建立职务科技成果资产单列管理制度，完善符合职务科技成果转化规律的国有资产管理模式；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dffa907e08c8_21 : Rule :=
  ⟨"利用财政性资金设立的研究开发机构、高等学校等单位", "利用财政性资金设立的研究开发机构、高等学校等单位", "", "建立职务科技成果资产单列管理制度，完善符合职务科技成果转化规律的国有资产管理模式", .duty⟩
theorem rule_dffa907e08c8_21 (e : Evidence) :
    review check_dffa907e08c8_21 e = outcome check_dffa907e08c8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_dffa907e08c8_21.context = .yes ∧ e.party check_dffa907e08c8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dffa907e08c8_21.action = .yes ∧ qualification check_dffa907e08c8_21 e = .yes :=
  review_iff check_dffa907e08c8_21 e
example : tests check_dffa907e08c8_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第九条（节选）　华侨投资者在本省投资应当符合国家和本省的产业政策、投资导向要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1787c6279cac_9 : Rule :=
  ⟨"华侨投资者在本省投资", "本分句依上下文确定的适用主体", "", "符合国家和本省的产业政策、投资导向要求", .duty⟩
theorem rule_1787c6279cac_9 (e : Evidence) :
    review check_1787c6279cac_9 e = outcome check_1787c6279cac_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1787c6279cac_9.context = .yes ∧ e.party check_1787c6279cac_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1787c6279cac_9.action = .yes ∧ qualification check_1787c6279cac_9 e = .yes :=
  review_iff check_1787c6279cac_9 e
example : tests check_1787c6279cac_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第二十一条（节选）　华侨投资者本人及其具有华侨身份的配偶、子女和所聘华侨员工，可以向居住地公安机关申请普通护照、往来港澳地区或者台湾地区的通行证和签注。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1787c6279cac_21 : Rule :=
  ⟨"华侨投资者本人及其具有华侨身份的配偶、子女和所聘华侨员工，", "本分句依上下文确定的适用主体", "", "向居住地公安机关申请普通护照、往来港澳地区或者台湾地区的通行证和签注", .choice⟩
theorem rule_1787c6279cac_21 (e : Evidence) :
    review check_1787c6279cac_21 e = outcome check_1787c6279cac_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1787c6279cac_21.context = .yes ∧ e.party check_1787c6279cac_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1787c6279cac_21.action = .yes ∧ qualification check_1787c6279cac_21 e = .yes :=
  review_iff check_1787c6279cac_21 e
example : tests check_1787c6279cac_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第二十条（节选）　台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，可以按照国家有关法律、行政法规的规定，向公安机关申请办理一定期限多次入出境手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ceedc21338d_20 : Rule :=
  ⟨"台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，", "本分句依上下文确定的适用主体", "", "按照国家有关法律、行政法规的规定，向公安机关申请办理一定期限多次入出境手续", .choice⟩
theorem rule_0ceedc21338d_20 (e : Evidence) :
    review check_0ceedc21338d_20 e = outcome check_0ceedc21338d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ceedc21338d_20.context = .yes ∧ e.party check_0ceedc21338d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ceedc21338d_20.action = .yes ∧ qualification check_0ceedc21338d_20 e = .yes :=
  review_iff check_0ceedc21338d_20 e
example : tests check_0ceedc21338d_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第二十二条（节选）　台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，可以凭在台湾地区取得的有效机动车驾驶证，在当地公安机关按规定申领同类型机动车驾驶证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ceedc21338d_22 : Rule :=
  ⟨"台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，", "本分句依上下文确定的适用主体", "", "凭在台湾地区取得的有效机动车驾驶证，在当地公安机关按规定申领同类型机动车驾驶证", .choice⟩
theorem rule_0ceedc21338d_22 (e : Evidence) :
    review check_0ceedc21338d_22 e = outcome check_0ceedc21338d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ceedc21338d_22.context = .yes ∧ e.party check_0ceedc21338d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ceedc21338d_22.action = .yes ∧ qualification check_0ceedc21338d_22 e = .yes :=
  review_iff check_0ceedc21338d_22 e
example : tests check_0ceedc21338d_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二十八条（节选）　港澳投资者与政府共同投资建设的非营利性医疗、教育、文化、养老、体育等公共服务项目，可以依法以划拨方式供地。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9387840c209b_28 : Rule :=
  ⟨"港澳投资者与政府共同投资建设的非营利性医疗、教育、文化、养老、体育等公共服务项目，", "本分句依上下文确定的适用主体", "依法", "以划拨方式供地", .choice⟩
theorem rule_9387840c209b_28 (e : Evidence) :
    review check_9387840c209b_28 e = outcome check_9387840c209b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9387840c209b_28.context = .yes ∧ e.party check_9387840c209b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9387840c209b_28.action = .yes ∧ qualification check_9387840c209b_28 e = .yes :=
  review_iff check_9387840c209b_28 e
example : tests check_9387840c209b_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第二十五条（节选）　信访人可以书面委托代理人代为提出信访事项并参与信访活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6b5b679d27a_25 : Rule :=
  ⟨"信访人", "本分句依上下文确定的适用主体", "", "书面委托代理人代为提出信访事项并参与信访活动", .choice⟩
theorem rule_b6b5b679d27a_25 (e : Evidence) :
    review check_b6b5b679d27a_25 e = outcome check_b6b5b679d27a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6b5b679d27a_25.context = .yes ∧ e.party check_b6b5b679d27a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6b5b679d27a_25.action = .yes ∧ qualification check_b6b5b679d27a_25 e = .yes :=
  review_iff check_b6b5b679d27a_25 e
example : tests check_b6b5b679d27a_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第六十一条（节选）　对走访人员中的精神障碍患者，信访工作机构应当通知其所在单位、监护人或者所在地的人民政府负责接回看管、治疗；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6b5b679d27a_61 : Rule :=
  ⟨"对走访人员中的精神障碍患者", "信访工作机构", "", "通知其所在单位、监护人或者所在地的人民政府负责接回看管、治疗", .duty⟩
theorem rule_b6b5b679d27a_61 (e : Evidence) :
    review check_b6b5b679d27a_61 e = outcome check_b6b5b679d27a_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6b5b679d27a_61.context = .yes ∧ e.party check_b6b5b679d27a_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6b5b679d27a_61.action = .yes ∧ qualification check_b6b5b679d27a_61 e = .yes :=
  review_iff check_b6b5b679d27a_61 e
example : tests check_b6b5b679d27a_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第六十二条（节选）　信访工作机构可以通知其所在单位、监护人或者所在地人民政府将其带回。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6b5b679d27a_62 : Rule :=
  ⟨"信访工作机构", "信访工作机构", "", "通知其所在单位、监护人或者所在地人民政府将其带回", .choice⟩
theorem rule_b6b5b679d27a_62 (e : Evidence) :
    review check_b6b5b679d27a_62 e = outcome check_b6b5b679d27a_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6b5b679d27a_62.context = .yes ∧ e.party check_b6b5b679d27a_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6b5b679d27a_62.action = .yes ∧ qualification check_b6b5b679d27a_62 e = .yes :=
  review_iff check_b6b5b679d27a_62 e
example : tests check_b6b5b679d27a_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第六十四条（节选）　对信访人进入接待场所时携带的危险物品、管制器具等危害公共安全的物品，应当依法予以收缴。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6b5b679d27a_64 : Rule :=
  ⟨"对信访人进入接待场所时携带的危险物品、管制器具等危害公共安全的物品，", "本分句依上下文确定的适用主体", "依法", "予以收缴", .duty⟩
theorem rule_b6b5b679d27a_64 (e : Evidence) :
    review check_b6b5b679d27a_64 e = outcome check_b6b5b679d27a_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6b5b679d27a_64.context = .yes ∧ e.party check_b6b5b679d27a_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6b5b679d27a_64.action = .yes ∧ qualification check_b6b5b679d27a_64 e = .yes :=
  review_iff check_b6b5b679d27a_64 e
example : tests check_b6b5b679d27a_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第十条（节选）　公安机关应当对公共交通经营者开展安全背景审查的内容、方法等提供具体指导和帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc8eb89f6135_10 : Rule :=
  ⟨"公安机关", "公安机关", "", "对公共交通经营者开展安全背景审查的内容、方法等提供具体指导和帮助", .duty⟩
theorem rule_fc8eb89f6135_10 (e : Evidence) :
    review check_fc8eb89f6135_10 e = outcome check_fc8eb89f6135_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_10.context = .yes ∧ e.party check_fc8eb89f6135_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_10.action = .yes ∧ qualification check_fc8eb89f6135_10 e = .yes :=
  review_iff check_fc8eb89f6135_10 e
example : tests check_fc8eb89f6135_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第十九条（节选）　公共交通经营者及其从业人员、乘客等应当自觉遵守公共交通运营治安管理规定，共同维护公共交通治安秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc8eb89f6135_19 : Rule :=
  ⟨"公共交通经营者及其从业人员、乘客等", "本分句依上下文确定的适用主体", "", "自觉遵守公共交通运营治安管理规定，共同维护公共交通治安秩序", .duty⟩
theorem rule_fc8eb89f6135_19 (e : Evidence) :
    review check_fc8eb89f6135_19 e = outcome check_fc8eb89f6135_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_19.context = .yes ∧ e.party check_fc8eb89f6135_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_19.action = .yes ∧ qualification check_fc8eb89f6135_19 e = .yes :=
  review_iff check_fc8eb89f6135_19 e
example : tests check_fc8eb89f6135_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第二十九条（节选）　人民法院、人民检察院，有关部门和单位、群团组织、行业协会，应当推动在城乡网格化社会治理中发挥法官、检察官、人民警察、律师、基层法律服务工作者、信访工作人员、人民调解员、法治宣传员等，参与提供公共法律服务的作用，防范化解矛盾纠纷，推进基层依法治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c30386814eb_29 : Rule :=
  ⟨"人民法院、人民检察院，有关部门和单位、群团组织、行业协会，", "本分句依上下文确定的适用主体", "", "推动在城乡网格化社会治理中发挥法官、检察官、人民警察、律师、基层法律服务工作者、信访工作人员、人民调解员、法治宣传员等，参与提供公共法律服务的作用，防范化解矛盾纠纷，推进基层依法治理", .duty⟩
theorem rule_0c30386814eb_29 (e : Evidence) :
    review check_0c30386814eb_29 e = outcome check_0c30386814eb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c30386814eb_29.context = .yes ∧ e.party check_0c30386814eb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c30386814eb_29.action = .yes ∧ qualification check_0c30386814eb_29 e = .yes :=
  review_iff check_0c30386814eb_29 e
example : tests check_0c30386814eb_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第十三条（节选）　公证员和公证员助理应当遵纪守法，恪守职业道德，依法审慎履行公证职责，保守执业秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b7b3c3720a4_13 : Rule :=
  ⟨"公证员和公证员助理", "本分句依上下文确定的适用主体", "", "遵纪守法，恪守职业道德，依法审慎履行公证职责，保守执业秘密", .duty⟩
theorem rule_0b7b3c3720a4_13 (e : Evidence) :
    review check_0b7b3c3720a4_13 e = outcome check_0b7b3c3720a4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7b3c3720a4_13.context = .yes ∧ e.party check_0b7b3c3720a4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7b3c3720a4_13.action = .yes ∧ qualification check_0b7b3c3720a4_13 e = .yes :=
  review_iff check_0b7b3c3720a4_13 e
example : tests check_0b7b3c3720a4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二十五条（节选）　各级交通运输主管部门应当加强对公路养护的指导、监督与检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1ae4f51926f_25 : Rule :=
  ⟨"各级交通运输主管部门", "各级交通运输主管部门", "", "加强对公路养护的指导、监督与检查", .duty⟩
theorem rule_e1ae4f51926f_25 (e : Evidence) :
    review check_e1ae4f51926f_25 e = outcome check_e1ae4f51926f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1ae4f51926f_25.context = .yes ∧ e.party check_e1ae4f51926f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1ae4f51926f_25.action = .yes ∧ qualification check_e1ae4f51926f_25 e = .yes :=
  review_iff check_e1ae4f51926f_25 e
example : tests check_e1ae4f51926f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第四十四条（节选）　公路经营管理单位应当配合做好相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1ae4f51926f_44 : Rule :=
  ⟨"公路经营管理单位", "公路经营管理单位", "", "配合做好相关工作", .duty⟩
theorem rule_e1ae4f51926f_44 (e : Evidence) :
    review check_e1ae4f51926f_44 e = outcome check_e1ae4f51926f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1ae4f51926f_44.context = .yes ∧ e.party check_e1ae4f51926f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1ae4f51926f_44.action = .yes ∧ qualification check_e1ae4f51926f_44 e = .yes :=
  review_iff check_e1ae4f51926f_44 e
example : tests check_e1ae4f51926f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第四十八条（节选）　对违法超限超载货运车辆，高速公路和公路渡口经营管理单位不得放行驶入，并报告有关交通运输主管部门、公安机关；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1ae4f51926f_48 : Rule :=
  ⟨"对违法超限超载货运车辆", "高速公路和公路渡口经营管理单位", "", "放行驶入，并报告有关交通运输主管部门、公安机关", .ban⟩
theorem rule_e1ae4f51926f_48 (e : Evidence) :
    review check_e1ae4f51926f_48 e = outcome check_e1ae4f51926f_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1ae4f51926f_48.context = .yes ∧ e.party check_e1ae4f51926f_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1ae4f51926f_48.action = .yes ∧ qualification check_e1ae4f51926f_48 e = .yes :=
  review_iff check_e1ae4f51926f_48 e
example : tests check_e1ae4f51926f_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第六十三条（节选）　对取得医疗机构执业许可的养老机构聘用的卫生专业技术人员，应当执行与其他医疗机构相同的执业资格、注册考核制度，在继续教育、职称评定、职业培训等方面享受同等待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56e31841522b_63 : Rule :=
  ⟨"对取得医疗机构执业许可的养老机构聘用的卫生专业技术人员，", "本分句依上下文确定的适用主体", "", "执行与其他医疗机构相同的执业资格、注册考核制度，在继续教育、职称评定、职业培训等方面享受同等待遇", .duty⟩
theorem rule_56e31841522b_63 (e : Evidence) :
    review check_56e31841522b_63 e = outcome check_56e31841522b_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_56e31841522b_63.context = .yes ∧ e.party check_56e31841522b_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56e31841522b_63.action = .yes ∧ qualification check_56e31841522b_63 e = .yes :=
  review_iff check_56e31841522b_63 e
example : tests check_56e31841522b_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十九条（节选）　船舶和港口、码头、装卸站从事固体散装危险货物装卸作业时，应当采取防护措施，防止装卸货物散漏落水，造成水域污染；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7881c7da7e2e_19 : Rule :=
  ⟨"船舶和港口、码头、装卸站从事固体散装危险货物装卸作业时，", "本分句依上下文确定的适用主体", "", "采取防护措施，防止装卸货物散漏落水，造成水域污染", .duty⟩
theorem rule_7881c7da7e2e_19 (e : Evidence) :
    review check_7881c7da7e2e_19 e = outcome check_7881c7da7e2e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7881c7da7e2e_19.context = .yes ∧ e.party check_7881c7da7e2e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7881c7da7e2e_19.action = .yes ∧ qualification check_7881c7da7e2e_19 e = .yes :=
  review_iff check_7881c7da7e2e_19 e
example : tests check_7881c7da7e2e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第二十四条（节选）　农业机械操作人员作业前，应当对农业机械进行安全查验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_911b9463b56c_24 : Rule :=
  ⟨"农业机械操作人员作业前，", "本分句依上下文确定的适用主体", "", "对农业机械进行安全查验", .duty⟩
theorem rule_911b9463b56c_24 (e : Evidence) :
    review check_911b9463b56c_24 e = outcome check_911b9463b56c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_911b9463b56c_24.context = .yes ∧ e.party check_911b9463b56c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_911b9463b56c_24.action = .yes ∧ qualification check_911b9463b56c_24 e = .yes :=
  review_iff check_911b9463b56c_24 e
example : tests check_911b9463b56c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第二十五条（节选）　农业机械管理部门应当对农业机械驾驶、操作人进行安全操作技能和安全知识的教育，纠正违法违章行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b293e4f4efd_25 : Rule :=
  ⟨"农业机械管理部门", "农业机械管理部门", "", "对农业机械驾驶、操作人进行安全操作技能和安全知识的教育，纠正违法违章行为", .duty⟩
theorem rule_6b293e4f4efd_25 (e : Evidence) :
    review check_6b293e4f4efd_25 e = outcome check_6b293e4f4efd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b293e4f4efd_25.context = .yes ∧ e.party check_6b293e4f4efd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b293e4f4efd_25.action = .yes ∧ qualification check_6b293e4f4efd_25 e = .yes :=
  review_iff check_6b293e4f4efd_25 e
example : tests check_6b293e4f4efd_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第二十八条（节选）　在处理农业机械事故时，对可能灭失或者以后难以取得的农业机械等证据，农业机械管理部门可以依法先行登记保存。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b293e4f4efd_28 : Rule :=
  ⟨"在处理农业机械事故时，对可能灭失或者以后难以取得的农业机械等证据", "农业机械管理部门", "依法", "先行登记保存", .choice⟩
theorem rule_6b293e4f4efd_28 (e : Evidence) :
    review check_6b293e4f4efd_28 e = outcome check_6b293e4f4efd_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b293e4f4efd_28.context = .yes ∧ e.party check_6b293e4f4efd_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b293e4f4efd_28.action = .yes ∧ qualification check_6b293e4f4efd_28 e = .yes :=
  review_iff check_6b293e4f4efd_28 e
example : tests check_6b293e4f4efd_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第二十一条（节选）　农业农村、林业部门和其他有关部门应当加强对农业生物物种资源的保护和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65d92ce3a959_21 : Rule :=
  ⟨"农业农村、林业部门和其他有关部门", "农业农村、林业部门和其他有关部门", "", "加强对农业生物物种资源的保护和管理", .duty⟩
theorem rule_65d92ce3a959_21 (e : Evidence) :
    review check_65d92ce3a959_21 e = outcome check_65d92ce3a959_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_65d92ce3a959_21.context = .yes ∧ e.party check_65d92ce3a959_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65d92ce3a959_21.action = .yes ∧ qualification check_65d92ce3a959_21 e = .yes :=
  review_iff check_65d92ce3a959_21 e
example : tests check_65d92ce3a959_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第二十八条（节选）　从事畜禽养殖的单位和个人应当采取有效措施，及时对畜禽粪污、尸体等废弃物进行收集、贮存、清运、无害化处理和资源化利用，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65d92ce3a959_28 : Rule :=
  ⟨"从事畜禽养殖的单位和个人", "从事畜禽养殖的单位和个人", "", "采取有效措施，及时对畜禽粪污、尸体等废弃物进行收集、贮存、清运、无害化处理和资源化利用，防止污染环境", .duty⟩
theorem rule_65d92ce3a959_28 (e : Evidence) :
    review check_65d92ce3a959_28 e = outcome check_65d92ce3a959_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_65d92ce3a959_28.context = .yes ∧ e.party check_65d92ce3a959_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65d92ce3a959_28.action = .yes ∧ qualification check_65d92ce3a959_28 e = .yes :=
  review_iff check_65d92ce3a959_28 e
example : tests check_65d92ce3a959_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第四十六条（节选）　县级以上地方人民政府应当组织农业农村、市场监管、公安、生态环境、交通运输、商务、林业等部门，建立健全种植、养殖、收购、储存、运输、加工、销售等环节农产品质量安全全程监督管理协作机制，明晰各环节工作职责，强化全链条监督管理合力，推进各部门信息共享，加强农产品质量安全风险管理、应急管理、追溯管理、监督检查、执法衔接等工作的协调配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_712c51b3bf79_46 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "组织农业农村、市场监管、公安、生态环境、交通运输、商务、林业等部门，建立健全种植、养殖、收购、储存、运输、加工、销售等环节农产品质量安全全程监督管理协作机制，明晰各环节工作职责，强化全链条监督管理合力，推进各部门信息共享，加强农产品质量安全风险管理、应急管理、追溯管理、监督检查、执法衔接等工作的协调配合", .duty⟩
theorem rule_712c51b3bf79_46 (e : Evidence) :
    review check_712c51b3bf79_46 e = outcome check_712c51b3bf79_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_712c51b3bf79_46.context = .yes ∧ e.party check_712c51b3bf79_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_712c51b3bf79_46.action = .yes ∧ qualification check_712c51b3bf79_46 e = .yes :=
  review_iff check_712c51b3bf79_46 e
example : tests check_712c51b3bf79_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第二十八条（节选）　违法超限运输以及载物超过核定载质量的车辆，不得在农村公路上行驶。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1053381eeca_28 : Rule :=
  ⟨"违法超限运输以及载物超过核定载质量的车辆，", "本分句依上下文确定的适用主体", "", "在农村公路上行驶", .ban⟩
theorem rule_d1053381eeca_28 (e : Evidence) :
    review check_d1053381eeca_28 e = outcome check_d1053381eeca_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1053381eeca_28.context = .yes ∧ e.party check_d1053381eeca_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1053381eeca_28.action = .yes ∧ qualification check_d1053381eeca_28 e = .yes :=
  review_iff check_d1053381eeca_28 e
example : tests check_d1053381eeca_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第二十八条（节选）　收取的承包费和租金归集体所有，应当及时入账核算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59d375b99fa9_28 : Rule :=
  ⟨"收取的承包费和租金归集体所有，", "本分句依上下文确定的适用主体", "及时", "入账核算", .duty⟩
theorem rule_59d375b99fa9_28 (e : Evidence) :
    review check_59d375b99fa9_28 e = outcome check_59d375b99fa9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_59d375b99fa9_28.context = .yes ∧ e.party check_59d375b99fa9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59d375b99fa9_28.action = .yes ∧ qualification check_59d375b99fa9_28 e = .yes :=
  review_iff check_59d375b99fa9_28 e
example : tests check_59d375b99fa9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第四十一条（节选）　农村集体经济组织在农村双层经营体制下，可以将农村集体经营性资产折股量化到本集体经济组织成员，通过股份合作形式设立村（社区）股份经济合作社。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59d375b99fa9_41 : Rule :=
  ⟨"农村集体经济组织在农村双层经营体制下，", "本分句依上下文确定的适用主体", "", "将农村集体经营性资产折股量化到本集体经济组织成员，通过股份合作形式设立村（社区）股份经济合作社", .choice⟩
theorem rule_59d375b99fa9_41 (e : Evidence) :
    review check_59d375b99fa9_41 e = outcome check_59d375b99fa9_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_59d375b99fa9_41.context = .yes ∧ e.party check_59d375b99fa9_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59d375b99fa9_41.action = .yes ∧ qualification check_59d375b99fa9_41 e = .yes :=
  review_iff check_59d375b99fa9_41 e
example : tests check_59d375b99fa9_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第七十五条（节选）　省人民代表大会及其常务委员会根据长三角地区高质量一体化发展的具体情况和实际需要，可以与上海市、浙江省、安徽省人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6c8d2f959a6_75 : Rule :=
  ⟨"省人民代表大会及其常务委员会根据长三角地区高质量一体化发展的具体情况和实际需要，", "本分句依上下文确定的适用主体", "", "与上海市、浙江省、安徽省人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_b6c8d2f959a6_75 (e : Evidence) :
    review check_b6c8d2f959a6_75 e = outcome check_b6c8d2f959a6_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6c8d2f959a6_75.context = .yes ∧ e.party check_b6c8d2f959a6_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6c8d2f959a6_75.action = .yes ∧ qualification check_b6c8d2f959a6_75 e = .yes :=
  review_iff check_b6c8d2f959a6_75 e
example : tests check_b6c8d2f959a6_75 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第三十四条（节选）　劳动者经劳动能力鉴定委员会确认丧失或者部分丧失劳动能力的，用人单位还应当给予劳动者不低于本人六个月工资的医疗补助费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8878110c6bcf_34 : Rule :=
  ⟨"劳动者经劳动能力鉴定委员会确认丧失或者部分丧失劳动能力的，用人单位还", "本分句依上下文确定的适用主体", "", "给予劳动者不低于本人六个月工资的医疗补助费", .duty⟩
theorem rule_8878110c6bcf_34 (e : Evidence) :
    review check_8878110c6bcf_34 e = outcome check_8878110c6bcf_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_8878110c6bcf_34.context = .yes ∧ e.party check_8878110c6bcf_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8878110c6bcf_34.action = .yes ∧ qualification check_8878110c6bcf_34 e = .yes :=
  review_iff check_8878110c6bcf_34 e
example : tests check_8878110c6bcf_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第三十六条（节选）　用工单位使用劳务派遣劳动者的人数占本单位用工总数的比例，不得超过国家规定的比例。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8878110c6bcf_36 : Rule :=
  ⟨"用工单位使用劳务派遣劳动者的人数占本单位用工总数的比例，", "本分句依上下文确定的适用主体", "", "超过国家规定的比例", .ban⟩
theorem rule_8878110c6bcf_36 (e : Evidence) :
    review check_8878110c6bcf_36 e = outcome check_8878110c6bcf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_8878110c6bcf_36.context = .yes ∧ e.party check_8878110c6bcf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8878110c6bcf_36.action = .yes ∧ qualification check_8878110c6bcf_36 e = .yes :=
  review_iff check_8878110c6bcf_36 e
example : tests check_8878110c6bcf_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第四十二条（节选）　学校不得通过中介机构或者劳务派遣单位组织、安排和管理实习工作。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8878110c6bcf_42 : Rule :=
  ⟨"学校", "学校", "", "通过中介机构或者劳务派遣单位组织、安排和管理实习工作", .ban⟩
theorem rule_8878110c6bcf_42 (e : Evidence) :
    review check_8878110c6bcf_42 e = outcome check_8878110c6bcf_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8878110c6bcf_42.context = .yes ∧ e.party check_8878110c6bcf_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8878110c6bcf_42.action = .yes ∧ qualification check_8878110c6bcf_42 e = .yes :=
  review_iff check_8878110c6bcf_42 e
example : tests check_8878110c6bcf_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三条（节选）　医疗保障事业应当以人民健康为中心，遵循覆盖全民、统筹城乡、公平统一、安全规范、可持续的原则，坚持医疗保障水平与经济社会发展水平相适应、权利与义务相对应，增强公平性和均衡性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_270edf5e71bd_3 : Rule :=
  ⟨"医疗保障事业", "本分句依上下文确定的适用主体", "", "以人民健康为中心，遵循覆盖全民、统筹城乡、公平统一、安全规范、可持续的原则，坚持医疗保障水平与经济社会发展水平相适应、权利与义务相对应，增强公平性和均衡性", .duty⟩
theorem rule_270edf5e71bd_3 (e : Evidence) :
    review check_270edf5e71bd_3 e = outcome check_270edf5e71bd_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_270edf5e71bd_3.context = .yes ∧ e.party check_270edf5e71bd_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270edf5e71bd_3.action = .yes ∧ qualification check_270edf5e71bd_3 e = .yes :=
  review_iff check_270edf5e71bd_3 e
example : tests check_270edf5e71bd_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第十八条（节选）　参保人员由城乡居民基本医疗保险转为职工基本医疗保险的，城乡居民基本医疗保险的缴费年限可以通过补差或者折算的办法，与职工基本医疗保险缴费年限合并计算。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_270edf5e71bd_18 : Rule :=
  ⟨"参保人员由城乡居民基本医疗保险转为职工基本医疗保险的，城乡居民基本医疗保险的缴费年限", "本分句依上下文确定的适用主体", "", "通过补差或者折算的办法，与职工基本医疗保险缴费年限合并计算", .choice⟩
theorem rule_270edf5e71bd_18 (e : Evidence) :
    review check_270edf5e71bd_18 e = outcome check_270edf5e71bd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_270edf5e71bd_18.context = .yes ∧ e.party check_270edf5e71bd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270edf5e71bd_18.action = .yes ∧ qualification check_270edf5e71bd_18 e = .yes :=
  review_iff check_270edf5e71bd_18 e
example : tests check_270edf5e71bd_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第三条（节选）　医疗纠纷预防应当坚持全面、系统、综合的工作方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_140d761491b5_3 : Rule :=
  ⟨"医疗纠纷预防", "本分句依上下文确定的适用主体", "", "坚持全面、系统、综合的工作方针", .duty⟩
theorem rule_140d761491b5_3 (e : Evidence) :
    review check_140d761491b5_3 e = outcome check_140d761491b5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d761491b5_3.context = .yes ∧ e.party check_140d761491b5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d761491b5_3.action = .yes ∧ qualification check_140d761491b5_3 e = .yes :=
  review_iff check_140d761491b5_3 e
example : tests check_140d761491b5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第六条（节选）　卫生健康行政等部门、医疗机构和报刊、广播、电视、网络等新闻媒体，应当加强医疗卫生管理法律、法规宣传，普及医疗卫生常识，引导公众理性对待医疗风险，倡导文明、和谐、互信的医患关系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_140d761491b5_6 : Rule :=
  ⟨"卫生健康行政等部门、医疗机构和报刊、广播、电视、网络等新闻媒体，", "本分句依上下文确定的适用主体", "", "加强医疗卫生管理法律、法规宣传，普及医疗卫生常识，引导公众理性对待医疗风险，倡导文明、和谐、互信的医患关系", .duty⟩
theorem rule_140d761491b5_6 (e : Evidence) :
    review check_140d761491b5_6 e = outcome check_140d761491b5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d761491b5_6.context = .yes ∧ e.party check_140d761491b5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d761491b5_6.action = .yes ∧ qualification check_140d761491b5_6 e = .yes :=
  review_iff check_140d761491b5_6 e
example : tests check_140d761491b5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第二十五条（节选）　尸检应当经死者近亲属同意并签字。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_140d761491b5_25 : Rule :=
  ⟨"尸检", "本分句依上下文确定的适用主体", "", "经死者近亲属同意并签字", .duty⟩
theorem rule_140d761491b5_25 (e : Evidence) :
    review check_140d761491b5_25 e = outcome check_140d761491b5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d761491b5_25.context = .yes ∧ e.party check_140d761491b5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d761491b5_25.action = .yes ∧ qualification check_140d761491b5_25 e = .yes :=
  review_iff check_140d761491b5_25 e
example : tests check_140d761491b5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第二十九条（节选）　设区的市可以根据实际情况，依法统筹设立医疗纠纷人民调解委员会。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_140d761491b5_29 : Rule :=
  ⟨"设区的市", "本分句依上下文确定的适用主体", "", "根据实际情况，依法统筹设立医疗纠纷人民调解委员会", .choice⟩
theorem rule_140d761491b5_29 (e : Evidence) :
    review check_140d761491b5_29 e = outcome check_140d761491b5_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d761491b5_29.context = .yes ∧ e.party check_140d761491b5_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d761491b5_29.action = .yes ∧ qualification check_140d761491b5_29 e = .yes :=
  review_iff check_140d761491b5_29 e
example : tests check_140d761491b5_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第三十九条（节选）　卫生健康行政部门在依照法律、行政法规的规定对医疗机构及其医务人员进行行政处理过程中，对需要进行医疗事故技术鉴定的，应当交由医学会组织鉴定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_140d761491b5_39 : Rule :=
  ⟨"卫生健康行政部门在依照法律、行政法规的规定对医疗机构及其医务人员进行行政处理过程中，对需要进行医疗事故技术鉴定的，", "本分句依上下文确定的适用主体", "", "交由医学会组织鉴定", .duty⟩
theorem rule_140d761491b5_39 (e : Evidence) :
    review check_140d761491b5_39 e = outcome check_140d761491b5_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d761491b5_39.context = .yes ∧ e.party check_140d761491b5_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d761491b5_39.action = .yes ∧ qualification check_140d761491b5_39 e = .yes :=
  review_iff check_140d761491b5_39 e
example : tests check_140d761491b5_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十一条（节选）　省、设区的市医学会和具有相应业务范围的司法鉴定机构（以下统称医疗损害鉴定机构）可以接受委托进行医疗损害鉴定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_140d761491b5_41 : Rule :=
  ⟨"省、设区的市医学会和具有相应业务范围的司法鉴定机构（以下统称医疗损害鉴定机构）", "本分句依上下文确定的适用主体", "", "接受委托进行医疗损害鉴定", .choice⟩
theorem rule_140d761491b5_41 (e : Evidence) :
    review check_140d761491b5_41 e = outcome check_140d761491b5_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_140d761491b5_41.context = .yes ∧ e.party check_140d761491b5_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_140d761491b5_41.action = .yes ∧ qualification check_140d761491b5_41 e = .yes :=
  review_iff check_140d761491b5_41 e
example : tests check_140d761491b5_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十八条（节选）　历史文化名城、名镇和历史文化保护区范围内的建设工程，应当避开地下文物古迹。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2890a8c09f0c_28 : Rule :=
  ⟨"历史文化名城、名镇和历史文化保护区范围内的建设工程，", "本分句依上下文确定的适用主体", "", "避开地下文物古迹", .duty⟩
theorem rule_2890a8c09f0c_28 (e : Evidence) :
    review check_2890a8c09f0c_28 e = outcome check_2890a8c09f0c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890a8c09f0c_28.context = .yes ∧ e.party check_2890a8c09f0c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890a8c09f0c_28.action = .yes ∧ qualification check_2890a8c09f0c_28 e = .yes :=
  review_iff check_2890a8c09f0c_28 e
example : tests check_2890a8c09f0c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第二十八条（节选）　公安机关应当将告诫书及有关信息录入执法办案信息系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dd8c7fba045f_28 : Rule :=
  ⟨"公安机关", "公安机关", "", "将告诫书及有关信息录入执法办案信息系统", .duty⟩
theorem rule_dd8c7fba045f_28 (e : Evidence) :
    review check_dd8c7fba045f_28 e = outcome check_dd8c7fba045f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd8c7fba045f_28.context = .yes ∧ e.party check_dd8c7fba045f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd8c7fba045f_28.action = .yes ∧ qualification check_dd8c7fba045f_28 e = .yes :=
  review_iff check_dd8c7fba045f_28 e
example : tests check_dd8c7fba045f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第三条（节选）　发展规划以及专项规划、区域规划的编制、实施和监督管理，应当坚持党的全面领导，全面贯彻习近平新时代中国特色社会主义思想；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e55bd150b552_3 : Rule :=
  ⟨"发展规划以及专项规划、区域规划的编制、实施和监督管理，", "本分句依上下文确定的适用主体", "", "坚持党的全面领导，全面贯彻习近平新时代中国特色社会主义思想", .duty⟩
theorem rule_e55bd150b552_3 (e : Evidence) :
    review check_e55bd150b552_3 e = outcome check_e55bd150b552_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e55bd150b552_3.context = .yes ∧ e.party check_e55bd150b552_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e55bd150b552_3.action = .yes ∧ qualification check_e55bd150b552_3 e = .yes :=
  review_iff check_e55bd150b552_3 e
example : tests check_e55bd150b552_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第七条（节选）　地方各级人民政府应当加强对重大高新技术产业化工程的组织实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84326c0042c0_7 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "", "加强对重大高新技术产业化工程的组织实施", .duty⟩
theorem rule_84326c0042c0_7 (e : Evidence) :
    review check_84326c0042c0_7 e = outcome check_84326c0042c0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_84326c0042c0_7.context = .yes ∧ e.party check_84326c0042c0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84326c0042c0_7.action = .yes ∧ qualification check_84326c0042c0_7 e = .yes :=
  review_iff check_84326c0042c0_7 e
example : tests check_84326c0042c0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第三十条（节选）　高新技术产业开发区（园）内依法出让土地使用权的收入，除按照规定上缴国家和省以及用于土地复垦开发的部分外，可以全部留给高新技术开发区（园）用于基础设施建设。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84326c0042c0_30 : Rule :=
  ⟨"高新技术产业开发区（园）内依法出让土地使用权的收入，除按照规定上缴国家和省以及用于土地复垦开发的部分外，", "本分句依上下文确定的适用主体", "", "全部留给高新技术开发区（园）用于基础设施建设", .choice⟩
theorem rule_84326c0042c0_30 (e : Evidence) :
    review check_84326c0042c0_30 e = outcome check_84326c0042c0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_84326c0042c0_30.context = .yes ∧ e.party check_84326c0042c0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84326c0042c0_30.action = .yes ∧ qualification check_84326c0042c0_30 e = .yes :=
  review_iff check_84326c0042c0_30 e
example : tests check_84326c0042c0_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
