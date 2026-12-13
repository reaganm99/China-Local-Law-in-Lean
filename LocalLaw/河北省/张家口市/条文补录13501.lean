import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第三十一条（节选）　察北管理区管委会、塞北管理区管委会、经济技术开发区管委会的地下水管理工作依照本条例执行。
转引依据与办理记录
-/
def check_cbef9b900c60_31 : Rule :=
  ⟨"察北管理区管委会、塞北管理区管委会、经济技术开发区管委会的地下水管理工作", "本条例", "执行", .direct⟩
theorem rule_cbef9b900c60_31 (e : Evidence) :
    documented check_cbef9b900c60_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_cbef9b900c60_31.matter = .yes ∧
      e.identified check_cbef9b900c60_31.basis = .yes ∧ e.fits check_cbef9b900c60_31.matter check_cbef9b900c60_31.basis = .yes ∧
      condition check_cbef9b900c60_31.mode e = true ∧ e.performed check_cbef9b900c60_31.basis check_cbef9b900c60_31.action = .yes :=
  documented_iff check_cbef9b900c60_31 e
example : tests check_cbef9b900c60_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三十九条（节选）　停车场经营者违反本条例第十八条第一款规定，未办理市场主体登记手续，私自经营停车场的，由市场监督管理部门会同有关部门，依照《无证无照经营查处办法》予以查处。
转引依据与办理记录
-/
def check_7ffe1730425c_39 : Rule :=
  ⟨"停车场经营者违反本条例第十八条第一款规定，未办理市场主体登记手续，私自经营停车场的，由市场监督管理部门会同有关部门，", "《无证无照经营查处办法》", "予以查处", .direct⟩
theorem rule_7ffe1730425c_39 (e : Evidence) :
    documented check_7ffe1730425c_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_7ffe1730425c_39.matter = .yes ∧
      e.identified check_7ffe1730425c_39.basis = .yes ∧ e.fits check_7ffe1730425c_39.matter check_7ffe1730425c_39.basis = .yes ∧
      condition check_7ffe1730425c_39.mode e = true ∧ e.performed check_7ffe1730425c_39.basis check_7ffe1730425c_39.action = .yes :=
  documented_iff check_7ffe1730425c_39 e
example : tests check_7ffe1730425c_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第三十四条（节选）　违反本条例规定的行为，其法律责任按照《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》《河北省城乡生活垃圾分类管理条例》等法律、法规的规定处理。
转引依据与办理记录
-/
def check_1f51a4a674b7_34 : Rule :=
  ⟨"违反本条例规定的行为，其法律责任", "《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》《河北省城乡生活垃圾分类管理条例》等法律、法规的规定", "处理", .direct⟩
theorem rule_1f51a4a674b7_34 (e : Evidence) :
    documented check_1f51a4a674b7_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f51a4a674b7_34.matter = .yes ∧
      e.identified check_1f51a4a674b7_34.basis = .yes ∧ e.fits check_1f51a4a674b7_34.matter check_1f51a4a674b7_34.basis = .yes ∧
      condition check_1f51a4a674b7_34.mode e = true ∧ e.performed check_1f51a4a674b7_34.basis check_1f51a4a674b7_34.action = .yes :=
  documented_iff check_1f51a4a674b7_34 e
example : tests check_1f51a4a674b7_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第四十条（节选）　蔚县行政区域内历史文化名镇、名村和传统村落的保护利用按照国家和本省有关法律法规执行。
转引依据与办理记录
-/
def check_87f7cfd59687_40 : Rule :=
  ⟨"蔚县行政区域内历史文化名镇、名村和传统村落的保护利用", "国家和本省有关法律法规", "执行", .direct⟩
theorem rule_87f7cfd59687_40 (e : Evidence) :
    documented check_87f7cfd59687_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_87f7cfd59687_40.matter = .yes ∧
      e.identified check_87f7cfd59687_40.basis = .yes ∧ e.fits check_87f7cfd59687_40.matter check_87f7cfd59687_40.basis = .yes ∧
      condition check_87f7cfd59687_40.mode e = true ∧ e.performed check_87f7cfd59687_40.basis check_87f7cfd59687_40.action = .yes :=
  documented_iff check_87f7cfd59687_40 e
example : tests check_87f7cfd59687_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
