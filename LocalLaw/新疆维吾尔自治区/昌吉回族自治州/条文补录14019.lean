import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第二十三条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_775e4a0c3ed5_23 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_775e4a0c3ed5_23 (e : Evidence) :
    documented check_775e4a0c3ed5_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_775e4a0c3ed5_23.matter = .yes ∧
      e.identified check_775e4a0c3ed5_23.basis = .yes ∧ e.fits check_775e4a0c3ed5_23.matter check_775e4a0c3ed5_23.basis = .yes ∧
      condition check_775e4a0c3ed5_23.mode e = true ∧ e.performed check_775e4a0c3ed5_23.basis check_775e4a0c3ed5_23.action = .yes :=
  documented_iff check_775e4a0c3ed5_23 e
example : tests check_775e4a0c3ed5_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二十八条（节选）　修剪所需费用按照自治区人民政府有关规定执行。
转引依据与办理记录
-/
def check_858cca8d8c7f_28 : Rule :=
  ⟨"修剪所需费用", "自治区人民政府有关规定", "执行", .direct⟩
theorem rule_858cca8d8c7f_28 (e : Evidence) :
    documented check_858cca8d8c7f_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_858cca8d8c7f_28.matter = .yes ∧
      e.identified check_858cca8d8c7f_28.basis = .yes ∧ e.fits check_858cca8d8c7f_28.matter check_858cca8d8c7f_28.basis = .yes ∧
      condition check_858cca8d8c7f_28.mode e = true ∧ e.performed check_858cca8d8c7f_28.basis check_858cca8d8c7f_28.action = .yes :=
  documented_iff check_858cca8d8c7f_28 e
example : tests check_858cca8d8c7f_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二十九条（节选）　城市、乡镇砍伐树木，应当依法经有管辖权的主管部门批准，并按照国家有关规定补植树木或者采取其他补救措施。
转引依据与办理记录
-/
def check_858cca8d8c7f_29 : Rule :=
  ⟨"城市、乡镇砍伐树木，应当依法经有管辖权的主管部门批准，并", "国家有关规定", "补植树木或者采取其他补救措施", .direct⟩
theorem rule_858cca8d8c7f_29 (e : Evidence) :
    documented check_858cca8d8c7f_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_858cca8d8c7f_29.matter = .yes ∧
      e.identified check_858cca8d8c7f_29.basis = .yes ∧ e.fits check_858cca8d8c7f_29.matter check_858cca8d8c7f_29.basis = .yes ∧
      condition check_858cca8d8c7f_29.mode e = true ∧ e.performed check_858cca8d8c7f_29.basis check_858cca8d8c7f_29.action = .yes :=
  documented_iff check_858cca8d8c7f_29 e
example : tests check_858cca8d8c7f_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二十六条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照相关法律、法规执行。
转引依据与办理记录
-/
def check_9e806c429d3f_26 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "相关法律、法规", "执行", .direct⟩
theorem rule_9e806c429d3f_26 (e : Evidence) :
    documented check_9e806c429d3f_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_9e806c429d3f_26.matter = .yes ∧
      e.identified check_9e806c429d3f_26.basis = .yes ∧ e.fits check_9e806c429d3f_26.matter check_9e806c429d3f_26.basis = .yes ∧
      condition check_9e806c429d3f_26.mode e = true ∧ e.performed check_9e806c429d3f_26.basis check_9e806c429d3f_26.action = .yes :=
  documented_iff check_9e806c429d3f_26 e
example : tests check_9e806c429d3f_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十七条（节选）　居民用户需要安装、改装、迁移、拆除户内燃气设施的，应当委托具有相应资质的经营单位按照相关技术标准和规范实施作业。
转引依据与办理记录
-/
def check_2604c7f7ecb3_17 : Rule :=
  ⟨"居民用户需要安装、改装、迁移、拆除户内燃气设施的，应当委托具有相应资质的经营单位", "相关技术标准和规范", "实施作业", .direct⟩
theorem rule_2604c7f7ecb3_17 (e : Evidence) :
    documented check_2604c7f7ecb3_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_2604c7f7ecb3_17.matter = .yes ∧
      e.identified check_2604c7f7ecb3_17.basis = .yes ∧ e.fits check_2604c7f7ecb3_17.matter check_2604c7f7ecb3_17.basis = .yes ∧
      condition check_2604c7f7ecb3_17.mode e = true ∧ e.performed check_2604c7f7ecb3_17.basis check_2604c7f7ecb3_17.action = .yes :=
  documented_iff check_2604c7f7ecb3_17 e
example : tests check_2604c7f7ecb3_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第二十二条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照相关法律、法规执行。
转引依据与办理记录
-/
def check_2604c7f7ecb3_22 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "相关法律、法规", "执行", .direct⟩
theorem rule_2604c7f7ecb3_22 (e : Evidence) :
    documented check_2604c7f7ecb3_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_2604c7f7ecb3_22.matter = .yes ∧
      e.identified check_2604c7f7ecb3_22.basis = .yes ∧ e.fits check_2604c7f7ecb3_22.matter check_2604c7f7ecb3_22.basis = .yes ∧
      condition check_2604c7f7ecb3_22.mode e = true ∧ e.performed check_2604c7f7ecb3_22.basis check_2604c7f7ecb3_22.action = .yes :=
  documented_iff check_2604c7f7ecb3_22 e
example : tests check_2604c7f7ecb3_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第二十四条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律法规予以执行。
转引依据与办理记录
-/
def check_81200a7c2e1b_24 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律法规", "予以执行", .direct⟩
theorem rule_81200a7c2e1b_24 (e : Evidence) :
    documented check_81200a7c2e1b_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_81200a7c2e1b_24.matter = .yes ∧
      e.identified check_81200a7c2e1b_24.basis = .yes ∧ e.fits check_81200a7c2e1b_24.matter check_81200a7c2e1b_24.basis = .yes ∧
      condition check_81200a7c2e1b_24.mode e = true ∧ e.performed check_81200a7c2e1b_24.basis check_81200a7c2e1b_24.action = .yes :=
  documented_iff check_81200a7c2e1b_24 e
example : tests check_81200a7c2e1b_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第六条（节选）　奇台县人民政府依照国家有关规定，组织有关主管部门协同江布拉克景区管委会在景区开展联合执法，依法及时查处在景区内实施的违法行为。
转引依据与办理记录
-/
def check_aa508585ef3c_6 : Rule :=
  ⟨"奇台县人民政府", "国家有关规定", "组织有关主管部门协同江布拉克景区管委会在景区开展联合执法，依法及时查处在景区内实施的违法行为", .direct⟩
theorem rule_aa508585ef3c_6 (e : Evidence) :
    documented check_aa508585ef3c_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa508585ef3c_6.matter = .yes ∧
      e.identified check_aa508585ef3c_6.basis = .yes ∧ e.fits check_aa508585ef3c_6.matter check_aa508585ef3c_6.basis = .yes ∧
      condition check_aa508585ef3c_6.mode e = true ∧ e.performed check_aa508585ef3c_6.basis check_aa508585ef3c_6.action = .yes :=
  documented_iff check_aa508585ef3c_6 e
example : tests check_aa508585ef3c_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二十六条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_aa508585ef3c_26 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_aa508585ef3c_26 (e : Evidence) :
    documented check_aa508585ef3c_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa508585ef3c_26.matter = .yes ∧
      e.identified check_aa508585ef3c_26.basis = .yes ∧ e.fits check_aa508585ef3c_26.matter check_aa508585ef3c_26.basis = .yes ∧
      condition check_aa508585ef3c_26.mode e = true ∧ e.performed check_aa508585ef3c_26.basis check_aa508585ef3c_26.action = .yes :=
  documented_iff check_aa508585ef3c_26 e
example : tests check_aa508585ef3c_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
