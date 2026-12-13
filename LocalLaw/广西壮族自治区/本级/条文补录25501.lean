import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十九条（节选）　人力资源服务机构通过互联网提供人力资源服务的，应当遵守国家有关网络安全、网络信息服务管理的规定
明示的遵守事项与依据
-/
def check_9384ca51bc0b_39 : Rule :=
  ⟨"人力资源服务机构通过互联网提供人力资源服务的，", "国家有关网络安全、网络信息服务管理的规定", "应当遵守", .direct⟩
theorem rule_9384ca51bc0b_39 (e : Evidence) :
    documented check_9384ca51bc0b_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_9384ca51bc0b_39.matter = .yes ∧
      e.identified check_9384ca51bc0b_39.basis = .yes ∧ e.fits check_9384ca51bc0b_39.matter check_9384ca51bc0b_39.basis = .yes ∧
      condition check_9384ca51bc0b_39.mode e = true ∧ e.performed check_9384ca51bc0b_39.basis check_9384ca51bc0b_39.action = .yes :=
  documented_iff check_9384ca51bc0b_39 e
example : tests check_9384ca51bc0b_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十五条（节选）　开办动物饲养场、动物隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，应当符合国家规定
明确适用的标准或规范
-/
def check_3e6731c08208_15 : Rule :=
  ⟨"开办动物饲养场、动物隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，", "国家规定", "应当符合", .direct⟩
theorem rule_3e6731c08208_15 (e : Evidence) :
    documented check_3e6731c08208_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_3e6731c08208_15.matter = .yes ∧
      e.identified check_3e6731c08208_15.basis = .yes ∧ e.fits check_3e6731c08208_15.matter check_3e6731c08208_15.basis = .yes ∧
      condition check_3e6731c08208_15.mode e = true ∧ e.performed check_3e6731c08208_15.basis check_3e6731c08208_15.action = .yes :=
  documented_iff check_3e6731c08208_15 e
example : tests check_3e6731c08208_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十一条（节选）　县级以上人民政府教育、公安、民政、司法行政、卫生健康等部门和人民法院、人民检察院、妇女联合会等单位应当按照各自职责
明示依据与义务适用事项
-/
def check_4857007dc93b_21 : Rule :=
  ⟨"县级以上人民政府教育、公安、民政、司法行政、卫生健康等部门和人民法院、人民检察院、妇女联合会等单位", "各自职责", "应当按照", .direct⟩
theorem rule_4857007dc93b_21 (e : Evidence) :
    documented check_4857007dc93b_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_4857007dc93b_21.matter = .yes ∧
      e.identified check_4857007dc93b_21.basis = .yes ∧ e.fits check_4857007dc93b_21.matter check_4857007dc93b_21.basis = .yes ∧
      condition check_4857007dc93b_21.mode e = true ∧ e.performed check_4857007dc93b_21.basis check_4857007dc93b_21.action = .yes :=
  documented_iff check_4857007dc93b_21 e
example : tests check_4857007dc93b_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二条（节选）　在本自治区行政区域内从事森林、林木的培育种植、采伐利用和森林、林木、林地的经营管理活动，必须遵守本办法
明示的遵守事项与依据
-/
def check_62b6d113b4d1_2 : Rule :=
  ⟨"在本自治区行政区域内从事森林、林木的培育种植、采伐利用和森林、林木、林地的经营管理活动，", "本办法", "必须遵守", .direct⟩
theorem rule_62b6d113b4d1_2 (e : Evidence) :
    documented check_62b6d113b4d1_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_62b6d113b4d1_2.matter = .yes ∧
      e.identified check_62b6d113b4d1_2.basis = .yes ∧ e.fits check_62b6d113b4d1_2.matter check_62b6d113b4d1_2.basis = .yes ∧
      condition check_62b6d113b4d1_2.mode e = true ∧ e.performed check_62b6d113b4d1_2.basis check_62b6d113b4d1_2.action = .yes :=
  documented_iff check_62b6d113b4d1_2 e
example : tests check_62b6d113b4d1_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十九条（节选）　自治区人民政府公安、司法行政、科技、卫生健康等部门应当按照国家和自治区有关规定
明示依据与义务适用事项
-/
def check_fc4f32a08667_39 : Rule :=
  ⟨"自治区人民政府公安、司法行政、科技、卫生健康等部门", "国家和自治区有关规定", "应当按照", .direct⟩
theorem rule_fc4f32a08667_39 (e : Evidence) :
    documented check_fc4f32a08667_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc4f32a08667_39.matter = .yes ∧
      e.identified check_fc4f32a08667_39.basis = .yes ∧ e.fits check_fc4f32a08667_39.matter check_fc4f32a08667_39.basis = .yes ∧
      condition check_fc4f32a08667_39.mode e = true ∧ e.performed check_fc4f32a08667_39.basis check_fc4f32a08667_39.action = .yes :=
  documented_iff check_fc4f32a08667_39 e
example : tests check_fc4f32a08667_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十七条（节选）　强制隔离戒毒场所应当按照国家规定
明示依据与义务适用事项
-/
def check_fc4f32a08667_47 : Rule :=
  ⟨"强制隔离戒毒场所", "国家规定", "应当按照", .direct⟩
theorem rule_fc4f32a08667_47 (e : Evidence) :
    documented check_fc4f32a08667_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc4f32a08667_47.matter = .yes ∧
      e.identified check_fc4f32a08667_47.basis = .yes ∧ e.fits check_fc4f32a08667_47.matter check_fc4f32a08667_47.basis = .yes ∧
      condition check_fc4f32a08667_47.mode e = true ∧ e.performed check_fc4f32a08667_47.basis check_fc4f32a08667_47.action = .yes :=
  documented_iff check_fc4f32a08667_47 e
example : tests check_fc4f32a08667_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十五条（节选）　快递服务组织应当按照邮政行业安全监督管理规定
明示依据与义务适用事项
-/
def check_395b168e7eb3_25 : Rule :=
  ⟨"快递服务组织", "邮政行业安全监督管理规定", "应当按照", .direct⟩
theorem rule_395b168e7eb3_25 (e : Evidence) :
    documented check_395b168e7eb3_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_395b168e7eb3_25.matter = .yes ∧
      e.identified check_395b168e7eb3_25.basis = .yes ∧ e.fits check_395b168e7eb3_25.matter check_395b168e7eb3_25.basis = .yes ∧
      condition check_395b168e7eb3_25.mode e = true ∧ e.performed check_395b168e7eb3_25.basis check_395b168e7eb3_25.action = .yes :=
  documented_iff check_395b168e7eb3_25 e
example : tests check_395b168e7eb3_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十七条（节选）　铁路运输企业应当按照国家和自治区有关规定
明示依据与义务适用事项
-/
def check_2defe9659d0d_47 : Rule :=
  ⟨"铁路运输企业", "国家和自治区有关规定", "应当按照", .direct⟩
theorem rule_2defe9659d0d_47 (e : Evidence) :
    documented check_2defe9659d0d_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_2defe9659d0d_47.matter = .yes ∧
      e.identified check_2defe9659d0d_47.basis = .yes ∧ e.fits check_2defe9659d0d_47.matter check_2defe9659d0d_47.basis = .yes ∧
      condition check_2defe9659d0d_47.mode e = true ∧ e.performed check_2defe9659d0d_47.basis check_2defe9659d0d_47.action = .yes :=
  documented_iff check_2defe9659d0d_47 e
example : tests check_2defe9659d0d_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
