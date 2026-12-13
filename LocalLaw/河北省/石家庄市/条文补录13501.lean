import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三十七条（节选）　非住宅热用户用于热费结算的热计量表发生计量失准的，计量热费按照双方合同约定执行。
转引依据与办理记录
-/
def check_9320edbd03ef_37 : Rule :=
  ⟨"非住宅热用户用于热费结算的热计量表发生计量失准的，计量热费", "双方合同约定", "执行", .direct⟩
theorem rule_9320edbd03ef_37 (e : Evidence) :
    documented check_9320edbd03ef_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_9320edbd03ef_37.matter = .yes ∧
      e.identified check_9320edbd03ef_37.basis = .yes ∧ e.fits check_9320edbd03ef_37.matter check_9320edbd03ef_37.basis = .yes ∧
      condition check_9320edbd03ef_37.mode e = true ∧ e.performed check_9320edbd03ef_37.basis check_9320edbd03ef_37.action = .yes :=
  documented_iff check_9320edbd03ef_37 e
example : tests check_9320edbd03ef_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第六十二条（节选）　省级以上人民政府批准设立的开发区、园区的供热用热参照本条例执行。
参照依据与可比性记录
-/
def check_9320edbd03ef_62 : Rule :=
  ⟨"省级以上人民政府批准设立的开发区、园区的供热用热", "本条例", "执行", .reference⟩
theorem rule_9320edbd03ef_62 (e : Evidence) :
    documented check_9320edbd03ef_62 e = true ↔ e.sameVersion = true ∧ e.inScope check_9320edbd03ef_62.matter = .yes ∧
      e.identified check_9320edbd03ef_62.basis = .yes ∧ e.fits check_9320edbd03ef_62.matter check_9320edbd03ef_62.basis = .yes ∧
      condition check_9320edbd03ef_62.mode e = true ∧ e.performed check_9320edbd03ef_62.basis check_9320edbd03ef_62.action = .yes :=
  documented_iff check_9320edbd03ef_62 e
example : tests check_9320edbd03ef_62 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第四十七条（节选）　县级以上人民政府所在地以外的建制镇的城区和省级以上人民政府批准设立的开发区、园区等区域的城市管理综合行政执法工作，参照本条例执行。
参照依据与可比性记录
-/
def check_9a37abb5fb9a_47 : Rule :=
  ⟨"县级以上人民政府所在地以外的建制镇的城区和省级以上人民政府批准设立的开发区、园区等区域的城市管理综合行政执法工作，", "本条例", "执行", .reference⟩
theorem rule_9a37abb5fb9a_47 (e : Evidence) :
    documented check_9a37abb5fb9a_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_9a37abb5fb9a_47.matter = .yes ∧
      e.identified check_9a37abb5fb9a_47.basis = .yes ∧ e.fits check_9a37abb5fb9a_47.matter check_9a37abb5fb9a_47.basis = .yes ∧
      condition check_9a37abb5fb9a_47.mode e = true ∧ e.performed check_9a37abb5fb9a_47.basis check_9a37abb5fb9a_47.action = .yes :=
  documented_iff check_9a37abb5fb9a_47 e
example : tests check_9a37abb5fb9a_47 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第三十七条（节选）　本条例施行前，已经明确由开发建设单位配套建设中小学校的项目，按照原规定执行。
转引依据与办理记录
-/
def check_cf6832bcf45d_37 : Rule :=
  ⟨"本条例施行前，已经明确由开发建设单位配套建设中小学校的项目，", "原规定", "执行", .direct⟩
theorem rule_cf6832bcf45d_37 (e : Evidence) :
    documented check_cf6832bcf45d_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf6832bcf45d_37.matter = .yes ∧
      e.identified check_cf6832bcf45d_37.basis = .yes ∧ e.fits check_cf6832bcf45d_37.matter check_cf6832bcf45d_37.basis = .yes ∧
      condition check_cf6832bcf45d_37.mode e = true ∧ e.performed check_cf6832bcf45d_37.basis check_cf6832bcf45d_37.action = .yes :=
  documented_iff check_cf6832bcf45d_37 e
example : tests check_cf6832bcf45d_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第五十八条（节选）　省级以上人民政府批准设立的开发区、园区的生活垃圾分类管理工作参照本条例执行。
参照依据与可比性记录
-/
def check_675c1008128c_58 : Rule :=
  ⟨"省级以上人民政府批准设立的开发区、园区的生活垃圾分类管理工作", "本条例", "执行", .reference⟩
theorem rule_675c1008128c_58 (e : Evidence) :
    documented check_675c1008128c_58 e = true ↔ e.sameVersion = true ∧ e.inScope check_675c1008128c_58.matter = .yes ∧
      e.identified check_675c1008128c_58.basis = .yes ∧ e.fits check_675c1008128c_58.matter check_675c1008128c_58.basis = .yes ∧
      condition check_675c1008128c_58.mode e = true ∧ e.performed check_675c1008128c_58.basis check_675c1008128c_58.action = .yes :=
  documented_iff check_675c1008128c_58 e
example : tests check_675c1008128c_58 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十九条（节选）　石家庄市人民政府可根据本条例制定具体规定。
转引依据与办理记录
-/
def check_cddf7c614ada_19 : Rule :=
  ⟨"石家庄市人民政府可", "本条例", "制定具体规定", .direct⟩
theorem rule_cddf7c614ada_19 (e : Evidence) :
    documented check_cddf7c614ada_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_cddf7c614ada_19.matter = .yes ∧
      e.identified check_cddf7c614ada_19.basis = .yes ∧ e.fits check_cddf7c614ada_19.matter check_cddf7c614ada_19.basis = .yes ∧
      condition check_cddf7c614ada_19.mode e = true ∧ e.performed check_cddf7c614ada_19.basis check_cddf7c614ada_19.action = .yes :=
  documented_iff check_cddf7c614ada_19 e
example : tests check_cddf7c614ada_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
