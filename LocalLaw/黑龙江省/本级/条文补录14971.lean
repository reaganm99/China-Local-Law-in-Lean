import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会（以下简称常务委员会）自身建设，使常务委员会组成人员更好地履行职责、开展工作，根据宪法和有关法律规定，参照《全国人民代表大会常务委员会组成人员守则》，总结实践经验，制定本守则。
首条整组目的和明示背景核对
-/
def check_f951edc41cab_1 : Rule :=
  ⟨["加强省人民代表大会常务委员会（以下简称常务委员会）自身建设，使常务委员会组成人员更好地履行职责、开展工作"], some "根据宪法和有关法律规定，参照《全国人民代表大会常务委员会组成人员守则》，总结实践经验", none⟩
theorem rule_f951edc41cab_1 (e : Review) :
    linked check_f951edc41cab_1 e = true ↔ e.sameVersion = true ∧ check_f951edc41cab_1.goals ≠ [] ∧
      (∀ g ∈ check_f951edc41cab_1.goals, e.supported g = true) ∧
      (∀ s, check_f951edc41cab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f951edc41cab_1.background = some s → e.identified s = true) :=
  linked_iff check_f951edc41cab_1 e
set_option maxRecDepth 4096 in
example : tests check_f951edc41cab_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第一条（节选）　为了坚持和完善人民代表大会制度，健全省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律规定，参照《中华人民共和国全国人民代表大会常务委员会议事规则》，总结常务委员会工作的实践经验，制定本规则。
首条整组目的和明示背景核对
-/
def check_7e6495edd671_1 : Rule :=
  ⟨["坚持和完善人民代表大会制度，健全省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权"], some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律规定，参照《中华人民共和国全国人民代表大会常务委员会议事规则》，总结常务委员会工作的实践经验", none⟩
theorem rule_7e6495edd671_1 (e : Review) :
    linked check_7e6495edd671_1 e = true ↔ e.sameVersion = true ∧ check_7e6495edd671_1.goals ≠ [] ∧
      (∀ g ∈ check_7e6495edd671_1.goals, e.supported g = true) ∧
      (∀ s, check_7e6495edd671_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7e6495edd671_1.background = some s → e.identified s = true) :=
  linked_iff check_7e6495edd671_1 e
set_option maxRecDepth 4096 in
example : tests check_7e6495edd671_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第一条（节选）　为规范公共场所和特种行业治安管理，维护社会治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》、《中华人民共和国人民警察法》等有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_864f6caba34a_1 : Rule :=
  ⟨["规范公共场所和特种行业治安管理，维护社会治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》、《中华人民共和国人民警察法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_864f6caba34a_1 (e : Review) :
    linked check_864f6caba34a_1 e = true ↔ e.sameVersion = true ∧ check_864f6caba34a_1.goals ≠ [] ∧
      (∀ g ∈ check_864f6caba34a_1.goals, e.supported g = true) ∧
      (∀ s, check_864f6caba34a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_864f6caba34a_1.background = some s → e.identified s = true) :=
  linked_iff check_864f6caba34a_1 e
set_option maxRecDepth 4096 in
example : tests check_864f6caba34a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第一条（节选）　为了规范公安机关警务辅助人员（以下简称辅警）管理，明确辅警岗位职责，保障辅警依法履职，维护辅警合法权益，发挥辅警在维护社会治安、打击违法犯罪、开展行政管理和服务人民群众等方面的作用，根据《中华人民共和国人民警察法》《公安机关组织管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1c05df9149d2_1 : Rule :=
  ⟨["规范公安机关警务辅助人员（以下简称辅警）管理，明确辅警岗位职责，保障辅警依法履职，维护辅警合法权益，发挥辅警在维护社会治安、打击违法犯罪、开展行政管理和服务人民群众等方面的作用"], some "根据《中华人民共和国人民警察法》《公安机关组织管理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_1c05df9149d2_1 (e : Review) :
    linked check_1c05df9149d2_1 e = true ↔ e.sameVersion = true ∧ check_1c05df9149d2_1.goals ≠ [] ∧
      (∀ g ∈ check_1c05df9149d2_1.goals, e.supported g = true) ∧
      (∀ s, check_1c05df9149d2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1c05df9149d2_1.background = some s → e.identified s = true) :=
  linked_iff check_1c05df9149d2_1 e
set_option maxRecDepth 4096 in
example : tests check_1c05df9149d2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第一条（节选）　为了加强医疗保障基金监督管理，保障基金安全，促进基金有效和可持续使用，维护公民医疗保障合法权益，根据《中华人民共和国社会保险法》、《医疗保障基金使用监督管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_afcbd31cdcbd_1 : Rule :=
  ⟨["加强医疗保障基金监督管理，保障基金安全，促进基金有效和可持续使用，维护公民医疗保障合法权益"], some "根据《中华人民共和国社会保险法》、《医疗保障基金使用监督管理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_afcbd31cdcbd_1 (e : Review) :
    linked check_afcbd31cdcbd_1 e = true ↔ e.sameVersion = true ∧ check_afcbd31cdcbd_1.goals ≠ [] ∧
      (∀ g ∈ check_afcbd31cdcbd_1.goals, e.supported g = true) ∧
      (∀ s, check_afcbd31cdcbd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_afcbd31cdcbd_1.background = some s → e.identified s = true) :=
  linked_iff check_afcbd31cdcbd_1 e
set_option maxRecDepth 4096 in
example : tests check_afcbd31cdcbd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第一条（节选）　为贯彻实施《中华人民共和国教师法》（以下简称《教师法》）结合我省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_34ed1c097421_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国教师法》（以下简称《教师法》）结合我省实际"], none, none⟩
theorem rule_34ed1c097421_1 (e : Review) :
    linked check_34ed1c097421_1 e = true ↔ e.sameVersion = true ∧ check_34ed1c097421_1.goals ≠ [] ∧
      (∀ g ∈ check_34ed1c097421_1.goals, e.supported g = true) ∧
      (∀ s, check_34ed1c097421_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_34ed1c097421_1.background = some s → e.identified s = true) :=
  linked_iff check_34ed1c097421_1 e
set_option maxRecDepth 4096 in
example : tests check_34ed1c097421_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第一条（节选）　为及时有效地应对水上突发事件，规范水上搜寻救助活动，保护水上人命安全和水域环境，减少财产损失，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_918676760e8d_1 : Rule :=
  ⟨["及时有效地应对水上突发事件，规范水上搜寻救助活动，保护水上人命安全和水域环境，减少财产损失"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_918676760e8d_1 (e : Review) :
    linked check_918676760e8d_1 e = true ↔ e.sameVersion = true ∧ check_918676760e8d_1.goals ≠ [] ∧
      (∀ g ∈ check_918676760e8d_1.goals, e.supported g = true) ∧
      (∀ s, check_918676760e8d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_918676760e8d_1.background = some s → e.identified s = true) :=
  linked_iff check_918676760e8d_1 e
set_option maxRecDepth 4096 in
example : tests check_918676760e8d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》及有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_6a7349b3b443_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》及有关法律、法规", some "结合本省实际"⟩
theorem rule_6a7349b3b443_1 (e : Review) :
    linked check_6a7349b3b443_1 e = true ↔ e.sameVersion = true ∧ check_6a7349b3b443_1.goals ≠ [] ∧
      (∀ g ∈ check_6a7349b3b443_1.goals, e.supported g = true) ∧
      (∀ s, check_6a7349b3b443_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6a7349b3b443_1.background = some s → e.identified s = true) :=
  linked_iff check_6a7349b3b443_1 e
set_option maxRecDepth 4096 in
example : tests check_6a7349b3b443_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第一条（节选）　为了维护社会治安秩序和社会和谐稳定，加强社会治安综合治理，根据全国人民代表大会常务委员会《关于加强社会治安综合治理的决定》，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ee201675896d_1 : Rule :=
  ⟨["维护社会治安秩序和社会和谐稳定，加强社会治安综合治理"], some "根据全国人民代表大会常务委员会《关于加强社会治安综合治理的决定》", some "结合本省实际"⟩
theorem rule_ee201675896d_1 (e : Review) :
    linked check_ee201675896d_1 e = true ↔ e.sameVersion = true ∧ check_ee201675896d_1.goals ≠ [] ∧
      (∀ g ∈ check_ee201675896d_1.goals, e.supported g = true) ∧
      (∀ s, check_ee201675896d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ee201675896d_1.background = some s → e.identified s = true) :=
  linked_iff check_ee201675896d_1 e
set_option maxRecDepth 4096 in
example : tests check_ee201675896d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
