import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第十一条（节选）　保洁员由村（居）民委员会，或者村（居）民小组等村（居）民自治组织聘用，按照聘用约定支付报酬。
转引依据与办理记录
-/
def check_15fd050bfd24_11 : Rule :=
  ⟨"保洁员由村（居）民委员会，或者村（居）民小组等村（居）民自治组织聘用，", "聘用约定", "支付报酬", .direct⟩
theorem rule_15fd050bfd24_11 (e : Evidence) :
    documented check_15fd050bfd24_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_15fd050bfd24_11.matter = .yes ∧
      e.identified check_15fd050bfd24_11.basis = .yes ∧ e.fits check_15fd050bfd24_11.matter check_15fd050bfd24_11.basis = .yes ∧
      condition check_15fd050bfd24_11.mode e = true ∧ e.performed check_15fd050bfd24_11.basis check_15fd050bfd24_11.action = .yes :=
  documented_iff check_15fd050bfd24_11 e
example : tests check_15fd050bfd24_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第十五条（节选）　乡村机械修理产生的废物，应当按照相关处置规定进行处理。
转引依据与办理记录
-/
def check_15fd050bfd24_15 : Rule :=
  ⟨"乡村机械修理产生的废物，应当", "相关处置规定", "进行处理", .direct⟩
theorem rule_15fd050bfd24_15 (e : Evidence) :
    documented check_15fd050bfd24_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_15fd050bfd24_15.matter = .yes ∧
      e.identified check_15fd050bfd24_15.basis = .yes ∧ e.fits check_15fd050bfd24_15.matter check_15fd050bfd24_15.basis = .yes ∧
      condition check_15fd050bfd24_15.mode e = true ∧ e.performed check_15fd050bfd24_15.basis check_15fd050bfd24_15.action = .yes :=
  documented_iff check_15fd050bfd24_15 e
example : tests check_15fd050bfd24_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第十六条（节选）　乡村范围内的餐饮单位、餐饮服务经营者、家庭和个人产生的餐厨剩余物应当按照相关处置规定进行存放、收集和处理。
转引依据与办理记录
-/
def check_15fd050bfd24_16 : Rule :=
  ⟨"乡村范围内的餐饮单位、餐饮服务经营者、家庭和个人产生的餐厨剩余物应当", "相关处置规定", "进行存放、收集和处理", .direct⟩
theorem rule_15fd050bfd24_16 (e : Evidence) :
    documented check_15fd050bfd24_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_15fd050bfd24_16.matter = .yes ∧
      e.identified check_15fd050bfd24_16.basis = .yes ∧ e.fits check_15fd050bfd24_16.matter check_15fd050bfd24_16.basis = .yes ∧
      condition check_15fd050bfd24_16.mode e = true ∧ e.performed check_15fd050bfd24_16.basis check_15fd050bfd24_16.action = .yes :=
  documented_iff check_15fd050bfd24_16 e
example : tests check_15fd050bfd24_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第三十条（节选）　自治州、县（市）人民政府应当根据本条例制定实施办法。
转引依据与办理记录
-/
def check_15fd050bfd24_30 : Rule :=
  ⟨"自治州、县（市）人民政府应当", "本条例", "制定实施办法", .direct⟩
theorem rule_15fd050bfd24_30 (e : Evidence) :
    documented check_15fd050bfd24_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_15fd050bfd24_30.matter = .yes ∧
      e.identified check_15fd050bfd24_30.basis = .yes ∧ e.fits check_15fd050bfd24_30.matter check_15fd050bfd24_30.basis = .yes ∧
      condition check_15fd050bfd24_30.mode e = true ∧ e.performed check_15fd050bfd24_30.basis check_15fd050bfd24_30.action = .yes :=
  documented_iff check_15fd050bfd24_30 e
example : tests check_15fd050bfd24_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第二十条（节选）　因避险、保护等，确需砍伐、采挖、移植乔木大树、护村林、景观林、龙山龙树的，按照法律法规的有关规定办理相关手续。
转引依据与办理记录
-/
def check_86d9aa2f4eb2_20 : Rule :=
  ⟨"因避险、保护等，确需砍伐、采挖、移植乔木大树、护村林、景观林、龙山龙树的，", "法律法规的有关规定", "办理相关手续", .direct⟩
theorem rule_86d9aa2f4eb2_20 (e : Evidence) :
    documented check_86d9aa2f4eb2_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_86d9aa2f4eb2_20.matter = .yes ∧
      e.identified check_86d9aa2f4eb2_20.basis = .yes ∧ e.fits check_86d9aa2f4eb2_20.matter check_86d9aa2f4eb2_20.basis = .yes ∧
      condition check_86d9aa2f4eb2_20.mode e = true ∧ e.performed check_86d9aa2f4eb2_20.basis check_86d9aa2f4eb2_20.action = .yes :=
  documented_iff check_86d9aa2f4eb2_20 e
example : tests check_86d9aa2f4eb2_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第三十六条（节选）　街道办事处、农场社区管委会、居民委员会参照本条例关于乡（镇）人民政府、村民委员会的规定，履行法治建设相关职责。
参照依据与可比性记录
-/
def check_cbceb2a9c5d9_36 : Rule :=
  ⟨"街道办事处、农场社区管委会、居民委员会", "本条例关于乡（镇）人民政府、村民委员会的规定", "履行法治建设相关职责", .reference⟩
theorem rule_cbceb2a9c5d9_36 (e : Evidence) :
    documented check_cbceb2a9c5d9_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_cbceb2a9c5d9_36.matter = .yes ∧
      e.identified check_cbceb2a9c5d9_36.basis = .yes ∧ e.fits check_cbceb2a9c5d9_36.matter check_cbceb2a9c5d9_36.basis = .yes ∧
      condition check_cbceb2a9c5d9_36.mode e = true ∧ e.performed check_cbceb2a9c5d9_36.basis check_cbceb2a9c5d9_36.action = .yes :=
  documented_iff check_cbceb2a9c5d9_36 e
example : tests check_cbceb2a9c5d9_36 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第三十六条（节选）　自治州人民政府应当根据本条例制定实施办法。
转引依据与办理记录
-/
def check_1e943acc02a0_36 : Rule :=
  ⟨"自治州人民政府应当", "本条例", "制定实施办法", .direct⟩
theorem rule_1e943acc02a0_36 (e : Evidence) :
    documented check_1e943acc02a0_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_1e943acc02a0_36.matter = .yes ∧
      e.identified check_1e943acc02a0_36.basis = .yes ∧ e.fits check_1e943acc02a0_36.matter check_1e943acc02a0_36.basis = .yes ∧
      condition check_1e943acc02a0_36.mode e = true ∧ e.performed check_1e943acc02a0_36.basis check_1e943acc02a0_36.action = .yes :=
  documented_iff check_1e943acc02a0_36 e
example : tests check_1e943acc02a0_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
