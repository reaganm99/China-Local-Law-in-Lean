import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十二条（节选）　各类文物按照文物保护的法律、法规进行保护。
转引依据与办理记录
-/
def check_8cd18d6a2722_22 : Rule :=
  ⟨"各类文物", "文物保护的法律、法规", "进行保护", .direct⟩
theorem rule_8cd18d6a2722_22 (e : Evidence) :
    documented check_8cd18d6a2722_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_8cd18d6a2722_22.matter = .yes ∧
      e.identified check_8cd18d6a2722_22.basis = .yes ∧ e.fits check_8cd18d6a2722_22.matter check_8cd18d6a2722_22.basis = .yes ∧
      condition check_8cd18d6a2722_22.mode e = true ∧ e.performed check_8cd18d6a2722_22.basis check_8cd18d6a2722_22.action = .yes :=
  documented_iff check_8cd18d6a2722_22 e
example : tests check_8cd18d6a2722_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第四十一条（节选）　风景名胜和古树名木等其他保护内容按照有关法律法规实施保护。
转引依据与办理记录
-/
def check_8cd18d6a2722_41 : Rule :=
  ⟨"风景名胜和古树名木等其他保护内容", "有关法律法规", "实施保护", .direct⟩
theorem rule_8cd18d6a2722_41 (e : Evidence) :
    documented check_8cd18d6a2722_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_8cd18d6a2722_41.matter = .yes ∧
      e.identified check_8cd18d6a2722_41.basis = .yes ∧ e.fits check_8cd18d6a2722_41.matter check_8cd18d6a2722_41.basis = .yes ∧
      condition check_8cd18d6a2722_41.mode e = true ∧ e.performed check_8cd18d6a2722_41.basis check_8cd18d6a2722_41.action = .yes :=
  documented_iff check_8cd18d6a2722_41 e
example : tests check_8cd18d6a2722_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第三十条（节选）　本市镇(乡)、村庄规划区内地下管线工程档案的管理,参照《长沙市城市地下管线工程档案管理条例》执行。
参照依据与可比性记录
-/
def check_f9d79e449f34_30 : Rule :=
  ⟨"本市镇(乡)、村庄规划区内地下管线工程档案的管理,", "《长沙市城市地下管线工程档案管理条例》", "执行", .reference⟩
theorem rule_f9d79e449f34_30 (e : Evidence) :
    documented check_f9d79e449f34_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_f9d79e449f34_30.matter = .yes ∧
      e.identified check_f9d79e449f34_30.basis = .yes ∧ e.fits check_f9d79e449f34_30.matter check_f9d79e449f34_30.basis = .yes ∧
      condition check_f9d79e449f34_30.mode e = true ∧ e.performed check_f9d79e449f34_30.basis check_f9d79e449f34_30.action = .yes :=
  documented_iff check_f9d79e449f34_30 e
example : tests check_f9d79e449f34_30 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第十四条（节选）　非农业建设经依法批准使用国有农场、林场、渔场土地，乡（镇）村公共设施、公益事业建设和农村村民集中安置使用本农村集体经济组织以外的农民集体所有土地，可以参照征收农民集体所有土地补偿标准执行。
参照依据与可比性记录
-/
def check_c5d8a3f74220_14 : Rule :=
  ⟨"非农业建设经依法批准使用国有农场、林场、渔场土地，乡（镇）村公共设施、公益事业建设和农村村民集中安置使用本农村集体经济组织以外的农民集体所有土地，可以", "征收农民集体所有土地补偿标准", "执行", .reference⟩
theorem rule_c5d8a3f74220_14 (e : Evidence) :
    documented check_c5d8a3f74220_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_c5d8a3f74220_14.matter = .yes ∧
      e.identified check_c5d8a3f74220_14.basis = .yes ∧ e.fits check_c5d8a3f74220_14.matter check_c5d8a3f74220_14.basis = .yes ∧
      condition check_c5d8a3f74220_14.mode e = true ∧ e.performed check_c5d8a3f74220_14.basis check_c5d8a3f74220_14.action = .yes :=
  documented_iff check_c5d8a3f74220_14 e
example : tests check_c5d8a3f74220_14 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十二条（节选）　农村集中居住点的生活垃圾投放容器，由乡（镇）人民政府、街道办事处按照前款第二项规定设置。
转引依据与办理记录
-/
def check_9a13eacbc090_22 : Rule :=
  ⟨"农村集中居住点的生活垃圾投放容器，由乡（镇）人民政府、街道办事处", "前款第二项规定", "设置", .direct⟩
theorem rule_9a13eacbc090_22 (e : Evidence) :
    documented check_9a13eacbc090_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_9a13eacbc090_22.matter = .yes ∧
      e.identified check_9a13eacbc090_22.basis = .yes ∧ e.fits check_9a13eacbc090_22.matter check_9a13eacbc090_22.basis = .yes ∧
      condition check_9a13eacbc090_22.mode e = true ∧ e.performed check_9a13eacbc090_22.basis check_9a13eacbc090_22.action = .yes :=
  documented_iff check_9a13eacbc090_22 e
example : tests check_9a13eacbc090_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第二十六条（节选）　因轨道交通建设需要迁改设施、管线、绿化的，由相应设施、管线、绿化产权单位或者管理单位按照轨道交通工程建设要求组织进行迁改，迁改前依法办理许可审批，迁改费用由轨道交通建设单位承担。
转引依据与办理记录
-/
def check_22e2bec29548_26 : Rule :=
  ⟨"因轨道交通建设需要迁改设施、管线、绿化的，由相应设施、管线、绿化产权单位或者管理单位", "轨道交通工程建设要求", "组织进行迁改，迁改前依法办理许可审批，迁改费用由轨道交通建设单位承担", .direct⟩
theorem rule_22e2bec29548_26 (e : Evidence) :
    documented check_22e2bec29548_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_22e2bec29548_26.matter = .yes ∧
      e.identified check_22e2bec29548_26.basis = .yes ∧ e.fits check_22e2bec29548_26.matter check_22e2bec29548_26.basis = .yes ∧
      condition check_22e2bec29548_26.mode e = true ∧ e.performed check_22e2bec29548_26.basis check_22e2bec29548_26.action = .yes :=
  documented_iff check_22e2bec29548_26 e
example : tests check_22e2bec29548_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
