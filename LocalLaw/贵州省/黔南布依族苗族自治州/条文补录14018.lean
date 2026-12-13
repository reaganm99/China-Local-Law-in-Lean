import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二十六条（节选）　人工林划为公益林的保护、管理和利用，参照本条例执行。
参照依据与可比性记录
-/
def check_10e42e71b973_26 : Rule :=
  ⟨"人工林划为公益林的保护、管理和利用，", "本条例", "执行", .reference⟩
theorem rule_10e42e71b973_26 (e : Evidence) :
    documented check_10e42e71b973_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_10e42e71b973_26.matter = .yes ∧
      e.identified check_10e42e71b973_26.basis = .yes ∧ e.fits check_10e42e71b973_26.matter check_10e42e71b973_26.basis = .yes ∧
      condition check_10e42e71b973_26.mode e = true ∧ e.performed check_10e42e71b973_26.basis check_10e42e71b973_26.action = .yes :=
  documented_iff check_10e42e71b973_26 e
example : tests check_10e42e71b973_26 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十七条（节选）　已建成的居民住宅区和在建居民住宅区规划建设幼儿园，参照本条例执行。
参照依据与可比性记录
-/
def check_25a9e8f2d5c8_37 : Rule :=
  ⟨"已建成的居民住宅区和在建居民住宅区规划建设幼儿园，", "本条例", "执行", .reference⟩
theorem rule_25a9e8f2d5c8_37 (e : Evidence) :
    documented check_25a9e8f2d5c8_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_25a9e8f2d5c8_37.matter = .yes ∧
      e.identified check_25a9e8f2d5c8_37.basis = .yes ∧ e.fits check_25a9e8f2d5c8_37.matter check_25a9e8f2d5c8_37.basis = .yes ∧
      condition check_25a9e8f2d5c8_37.mode e = true ∧ e.performed check_25a9e8f2d5c8_37.basis check_25a9e8f2d5c8_37.action = .yes :=
  documented_iff check_25a9e8f2d5c8_37 e
example : tests check_25a9e8f2d5c8_37 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十八条（节选）　自治州人民政府可以根据本条例规定制定具体实施细则。
转引依据与办理记录
-/
def check_25a9e8f2d5c8_38 : Rule :=
  ⟨"自治州人民政府可以", "本条例规定", "制定具体实施细则", .direct⟩
theorem rule_25a9e8f2d5c8_38 (e : Evidence) :
    documented check_25a9e8f2d5c8_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_25a9e8f2d5c8_38.matter = .yes ∧
      e.identified check_25a9e8f2d5c8_38.basis = .yes ∧ e.fits check_25a9e8f2d5c8_38.matter check_25a9e8f2d5c8_38.basis = .yes ∧
      condition check_25a9e8f2d5c8_38.mode e = true ∧ e.performed check_25a9e8f2d5c8_38.basis check_25a9e8f2d5c8_38.action = .yes :=
  documented_iff check_25a9e8f2d5c8_38 e
example : tests check_25a9e8f2d5c8_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第二十六条（节选）　鼓励公民、法人和其他组织收藏的水书文献典籍原件，按照国家档案管理规范要求报档案部门登记。
转引依据与办理记录
-/
def check_73beec086c2f_26 : Rule :=
  ⟨"鼓励公民、法人和其他组织收藏的水书文献典籍原件，", "国家档案管理规范要求", "报档案部门登记", .direct⟩
theorem rule_73beec086c2f_26 (e : Evidence) :
    documented check_73beec086c2f_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_73beec086c2f_26.matter = .yes ∧
      e.identified check_73beec086c2f_26.basis = .yes ∧ e.fits check_73beec086c2f_26.matter check_73beec086c2f_26.basis = .yes ∧
      condition check_73beec086c2f_26.mode e = true ∧ e.performed check_73beec086c2f_26.basis check_73beec086c2f_26.action = .yes :=
  documented_iff check_73beec086c2f_26 e
example : tests check_73beec086c2f_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十九条（节选）　涟江流域内县级以上人民政府生态环境行政主管部门，应当根据限制排污总量意见，将水污染排放总量控制指标分解落实到排污单位，并严格实行排污许可制度，确保河流纳污总量在控制范围内。
转引依据与办理记录
-/
def check_045539edf29e_29 : Rule :=
  ⟨"涟江流域内县级以上人民政府生态环境行政主管部门，应当", "限制排污总量意见", "将水污染排放总量控制指标分解落实到排污单位，并严格实行排污许可制度，确保河流纳污总量在控制范围内", .direct⟩
theorem rule_045539edf29e_29 (e : Evidence) :
    documented check_045539edf29e_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_045539edf29e_29.matter = .yes ∧
      e.identified check_045539edf29e_29.basis = .yes ∧ e.fits check_045539edf29e_29.matter check_045539edf29e_29.basis = .yes ∧
      condition check_045539edf29e_29.mode e = true ∧ e.performed check_045539edf29e_29.basis check_045539edf29e_29.action = .yes :=
  documented_iff check_045539edf29e_29 e
example : tests check_045539edf29e_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
