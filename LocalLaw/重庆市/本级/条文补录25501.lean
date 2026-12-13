import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第四十八条（节选）　但是，应当按照本条例
明示依据与义务适用事项
-/
def check_94ba3c592b64_48 : Rule :=
  ⟨"但是，", "本条例", "应当按照", .direct⟩
theorem rule_94ba3c592b64_48 (e : Evidence) :
    documented check_94ba3c592b64_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_94ba3c592b64_48.matter = .yes ∧
      e.identified check_94ba3c592b64_48.basis = .yes ∧ e.fits check_94ba3c592b64_48.matter check_94ba3c592b64_48.basis = .yes ∧
      condition check_94ba3c592b64_48.mode e = true ∧ e.performed check_94ba3c592b64_48.basis check_94ba3c592b64_48.action = .yes :=
  documented_iff check_94ba3c592b64_48 e
example : tests check_94ba3c592b64_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第二十三条（节选）　建设、运营网络或者通过网络提供服务的个人、组织，应当按照法律、法规
明示依据与义务适用事项
-/
def check_6bd4072b5580_23 : Rule :=
  ⟨"建设、运营网络或者通过网络提供服务的个人、组织，", "法律、法规", "应当按照", .direct⟩
theorem rule_6bd4072b5580_23 (e : Evidence) :
    documented check_6bd4072b5580_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_6bd4072b5580_23.matter = .yes ∧
      e.identified check_6bd4072b5580_23.basis = .yes ∧ e.fits check_6bd4072b5580_23.matter check_6bd4072b5580_23.basis = .yes ∧
      condition check_6bd4072b5580_23.mode e = true ∧ e.performed check_6bd4072b5580_23.basis check_6bd4072b5580_23.action = .yes :=
  documented_iff check_6bd4072b5580_23 e
example : tests check_6bd4072b5580_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十三条（节选）　经济信息、公安、交通运输、大数据发展、网信、通信管理等部门应当按照各自职责
明示依据与义务适用事项
-/
def check_9b47cd5a9146_33 : Rule :=
  ⟨"经济信息、公安、交通运输、大数据发展、网信、通信管理等部门", "各自职责", "应当按照", .direct⟩
theorem rule_9b47cd5a9146_33 (e : Evidence) :
    documented check_9b47cd5a9146_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_9b47cd5a9146_33.matter = .yes ∧
      e.identified check_9b47cd5a9146_33.basis = .yes ∧ e.fits check_9b47cd5a9146_33.matter check_9b47cd5a9146_33.basis = .yes ∧
      condition check_9b47cd5a9146_33.mode e = true ∧ e.performed check_9b47cd5a9146_33.basis check_9b47cd5a9146_33.action = .yes :=
  documented_iff check_9b47cd5a9146_33 e
example : tests check_9b47cd5a9146_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十三条（节选）　收集、贮存、运输、处置、利用危险废物的场所、设施、设备和容器、包装物及其他物品转作他用时，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_35b3ceb95a12_53 : Rule :=
  ⟨"收集、贮存、运输、处置、利用危险废物的场所、设施、设备和容器、包装物及其他物品转作他用时，", "国家有关规定", "应当按照", .direct⟩
theorem rule_35b3ceb95a12_53 (e : Evidence) :
    documented check_35b3ceb95a12_53 e = true ↔ e.sameVersion = true ∧ e.inScope check_35b3ceb95a12_53.matter = .yes ∧
      e.identified check_35b3ceb95a12_53.basis = .yes ∧ e.fits check_35b3ceb95a12_53.matter check_35b3ceb95a12_53.basis = .yes ∧
      condition check_35b3ceb95a12_53.mode e = true ∧ e.performed check_35b3ceb95a12_53.basis check_35b3ceb95a12_53.action = .yes :=
  documented_iff check_35b3ceb95a12_53 e
example : tests check_35b3ceb95a12_53 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十五条（节选）　人力社保、卫生计生部门应当按照国家和本市有关规定
明示依据与义务适用事项
-/
def check_829fc067c267_25 : Rule :=
  ⟨"人力社保、卫生计生部门", "国家和本市有关规定", "应当按照", .direct⟩
theorem rule_829fc067c267_25 (e : Evidence) :
    documented check_829fc067c267_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_829fc067c267_25.matter = .yes ∧
      e.identified check_829fc067c267_25.basis = .yes ∧ e.fits check_829fc067c267_25.matter check_829fc067c267_25.basis = .yes ∧
      condition check_829fc067c267_25.mode e = true ∧ e.performed check_829fc067c267_25.basis check_829fc067c267_25.action = .yes :=
  documented_iff check_829fc067c267_25 e
example : tests check_829fc067c267_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
