import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第五条（节选）　自治州、县（市）人民政府按照全国统一大市场建设要求，落实国家、省发展战略，加强与毗邻地区交流合作，推动政务服务协作、执法协同和资质互认，促进要素自由流动和高效配置。
转引依据与办理记录
-/
def check_d25c599932f0_5 : Rule :=
  ⟨"自治州、县（市）人民政府", "全国统一大市场建设要求", "落实国家、省发展战略，加强与毗邻地区交流合作，推动政务服务协作、执法协同和资质互认，促进要素自由流动和高效配置", .direct⟩
theorem rule_d25c599932f0_5 (e : Evidence) :
    documented check_d25c599932f0_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_d25c599932f0_5.matter = .yes ∧
      e.identified check_d25c599932f0_5.basis = .yes ∧ e.fits check_d25c599932f0_5.matter check_d25c599932f0_5.basis = .yes ∧
      condition check_d25c599932f0_5.mode e = true ∧ e.performed check_d25c599932f0_5.basis check_d25c599932f0_5.action = .yes :=
  documented_iff check_d25c599932f0_5 e
example : tests check_d25c599932f0_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十二条（节选）　自治州人民政府及其有关部门应当按照国家有关规定，依托全省统一的工程建设项目审批相关信息平台，开展工程建设项目分阶段审批，推行数字审图、方案联审、多测合一、联合验收等方式，提高审批效能。
转引依据与办理记录
-/
def check_d25c599932f0_12 : Rule :=
  ⟨"自治州人民政府及其有关部门应当", "国家有关规定", "依托全省统一的工程建设项目审批相关信息平台，开展工程建设项目分阶段审批，推行数字审图、方案联审、多测合一、联合验收等方式，提高审批效能", .direct⟩
theorem rule_d25c599932f0_12 (e : Evidence) :
    documented check_d25c599932f0_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_d25c599932f0_12.matter = .yes ∧
      e.identified check_d25c599932f0_12.basis = .yes ∧ e.fits check_d25c599932f0_12.matter check_d25c599932f0_12.basis = .yes ∧
      condition check_d25c599932f0_12.mode e = true ∧ e.performed check_d25c599932f0_12.basis check_d25c599932f0_12.action = .yes :=
  documented_iff check_d25c599932f0_12 e
example : tests check_d25c599932f0_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十九条（节选）　自治州人民政府应当根据本条例制定实施办法。
转引依据与办理记录
-/
def check_5fbb5c80a713_59 : Rule :=
  ⟨"自治州人民政府应当", "本条例", "制定实施办法", .direct⟩
theorem rule_5fbb5c80a713_59 (e : Evidence) :
    documented check_5fbb5c80a713_59 e = true ↔ e.sameVersion = true ∧ e.inScope check_5fbb5c80a713_59.matter = .yes ∧
      e.identified check_5fbb5c80a713_59.basis = .yes ∧ e.fits check_5fbb5c80a713_59.matter check_5fbb5c80a713_59.basis = .yes ∧
      condition check_5fbb5c80a713_59.mode e = true ∧ e.performed check_5fbb5c80a713_59.basis check_5fbb5c80a713_59.action = .yes :=
  documented_iff check_5fbb5c80a713_59 e
example : tests check_5fbb5c80a713_59 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十条（节选）　对在安宁河流域保护工作中做出突出贡献的公民、法人和其他组织按照国家和省有关规定予以表彰和奖励。
转引依据与办理记录
-/
def check_25d18bb74d44_10 : Rule :=
  ⟨"对在安宁河流域保护工作中做出突出贡献的公民、法人和其他组织", "国家和省有关规定", "予以表彰和奖励", .direct⟩
theorem rule_25d18bb74d44_10 (e : Evidence) :
    documented check_25d18bb74d44_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_25d18bb74d44_10.matter = .yes ∧
      e.identified check_25d18bb74d44_10.basis = .yes ∧ e.fits check_25d18bb74d44_10.matter check_25d18bb74d44_10.basis = .yes ∧
      condition check_25d18bb74d44_10.mode e = true ∧ e.performed check_25d18bb74d44_10.basis check_25d18bb74d44_10.action = .yes :=
  documented_iff check_25d18bb74d44_10 e
example : tests check_25d18bb74d44_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
