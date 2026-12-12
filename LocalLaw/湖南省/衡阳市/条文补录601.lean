import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第二十四条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
分句条件义务
-/
def check_1085f4ddfce7_24 : Branch := ⟨.d, "对有关的专门委员会的审议意见没有采纳的", "", "向有关的专门委员会反馈", ""⟩
theorem rule_1085f4ddfce7_24 (e) :
    evaluate check_1085f4ddfce7_24 e = .opposed ↔ Violated check_1085f4ddfce7_24 e :=
  conflict_iff _ _
example : tests check_1085f4ddfce7_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第二十一条（节选）　村民委员会发现村民有违法建房行为的，应当劝阻其停止违法行为，并及时向乡（镇）人民政府报告。
条件下的两项义务
-/
def check_200235256754_21 : Branch := ⟨.dd, "村民委员会发现村民有违法建房行为的", "", "劝阻其停止违法行为", "及时向乡（镇）人民政府报告"⟩
theorem rule_200235256754_21 (e) :
    evaluate check_200235256754_21 e = .opposed ↔ Violated check_200235256754_21 e :=
  conflict_iff _ _
example : tests check_200235256754_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第二十条（节选）　组织群众扑救森林火灾的，不得动员残疾人、孕妇和未成年人以及其他不适宜参加森林火灾扑救的人员参加森林火灾扑救工作。
分句条件禁止
-/
def check_87b13c36a89b_20 : Branch := ⟨.b, "组织群众扑救森林火灾的", "", "动员残疾人、孕妇和未成年人以及其他不适宜参加森林火灾扑救的人员参加森林火灾扑救工作", ""⟩
theorem rule_87b13c36a89b_20 (e) :
    evaluate check_87b13c36a89b_20 e = .opposed ↔ Violated check_87b13c36a89b_20 e :=
  conflict_iff _ _
example : tests check_87b13c36a89b_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第十四条（节选）　对无权管辖的，应当在三个工作日内将相关线索和资料移送有管辖权的查处部门、乡（镇）人民政府。
分句条件义务
-/
def check_bb257f50462f_14 : Branch := ⟨.d, "对无权管辖的", "", "在三个工作日内将相关线索和资料移送有管辖权的查处部门、乡（镇）人民政府", ""⟩
theorem rule_bb257f50462f_14 (e) :
    evaluate check_bb257f50462f_14 e = .opposed ↔ Violated check_bb257f50462f_14 e :=
  conflict_iff _ _
example : tests check_bb257f50462f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第二十条（节选）　查处部门对已经建成的违法建设作出限期拆除决定的，应当在违法建（构）筑物的显著位置和报纸、网络等公共媒体上予以公告；
分句条件义务
-/
def check_bb257f50462f_20 : Branch := ⟨.d, "查处部门对已经建成的违法建设作出限期拆除决定的", "", "在违法建（构）筑物的显著位置和报纸、网络等公共媒体上予以公告", ""⟩
theorem rule_bb257f50462f_20 (e) :
    evaluate check_bb257f50462f_20 e = .opposed ↔ Violated check_bb257f50462f_20 e :=
  conflict_iff _ _
example : tests check_bb257f50462f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第二十一条（节选）　对违法建设实施拆除的，查处部门、乡（镇）人民政府应当通知当事人搬离违法建筑物内的财物；
分句条件义务
-/
def check_bb257f50462f_21 : Branch := ⟨.d, "对违法建设实施拆除的", "查处部门、乡（镇）人民政府", "通知当事人搬离违法建筑物内的财物", ""⟩
theorem rule_bb257f50462f_21 (e) :
    evaluate check_bb257f50462f_21 e = .opposed ↔ Violated check_bb257f50462f_21 e :=
  conflict_iff _ _
example : tests check_bb257f50462f_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第二十二条（节选）　任何单位和个人不得进行违法建设，不得利用违法建设获利。
两项禁止
-/
def check_bb257f50462f_22 : Branch := ⟨.bb, "", "任何单位和个人", "进行违法建设", "利用违法建设获利"⟩
theorem rule_bb257f50462f_22 (e) :
    evaluate check_bb257f50462f_22 e = .opposed ↔ Violated check_bb257f50462f_22 e :=
  conflict_iff _ _
example : tests check_bb257f50462f_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
