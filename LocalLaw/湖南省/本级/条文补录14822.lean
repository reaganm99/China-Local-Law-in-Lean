import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第二十条（节选）　乡镇人民政府及其工作机构设置银行账户，应当按照国家规定，报经上级财政部门批准。
转引依据与办理记录
-/
def check_a3165bd450e6_20 : Rule :=
  ⟨"乡镇人民政府及其工作机构设置银行账户，应当", "国家规定", "报经上级财政部门批准", .direct⟩
theorem rule_a3165bd450e6_20 (e : Evidence) :
    documented check_a3165bd450e6_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_a3165bd450e6_20.matter = .yes ∧
      e.identified check_a3165bd450e6_20.basis = .yes ∧ e.fits check_a3165bd450e6_20.matter check_a3165bd450e6_20.basis = .yes ∧
      condition check_a3165bd450e6_20.mode e = true ∧ e.performed check_a3165bd450e6_20.basis check_a3165bd450e6_20.action = .yes :=
  documented_iff check_a3165bd450e6_20 e
example : tests check_a3165bd450e6_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第四十一条（节选）　街道办事处的财政资金、资产债务的管理及其监督活动，参照本条例执行。
参照依据与可比性记录
-/
def check_a3165bd450e6_41 : Rule :=
  ⟨"街道办事处的财政资金、资产债务的管理及其监督活动，", "本条例", "执行", .reference⟩
theorem rule_a3165bd450e6_41 (e : Evidence) :
    documented check_a3165bd450e6_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_a3165bd450e6_41.matter = .yes ∧
      e.identified check_a3165bd450e6_41.basis = .yes ∧ e.fits check_a3165bd450e6_41.matter check_a3165bd450e6_41.basis = .yes ∧
      condition check_a3165bd450e6_41.mode e = true ∧ e.performed check_a3165bd450e6_41.basis check_a3165bd450e6_41.action = .yes :=
  documented_iff check_a3165bd450e6_41 e
example : tests check_a3165bd450e6_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十六条（节选）　工资集体协议有效期届满，职工方或者企业方认为需要重新协商的，应当按照本条例规定的程序进行。
转引依据与办理记录
-/
def check_89b834292f78_36 : Rule :=
  ⟨"工资集体协议有效期届满，职工方或者企业方认为需要重新协商的，应当", "本条例规定的程序", "进行", .direct⟩
theorem rule_89b834292f78_36 (e : Evidence) :
    documented check_89b834292f78_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_89b834292f78_36.matter = .yes ∧
      e.identified check_89b834292f78_36.basis = .yes ∧ e.fits check_89b834292f78_36.matter check_89b834292f78_36.basis = .yes ∧
      condition check_89b834292f78_36.mode e = true ∧ e.performed check_89b834292f78_36.basis check_89b834292f78_36.action = .yes :=
  documented_iff check_89b834292f78_36 e
example : tests check_89b834292f78_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文节选
第十条（节选）　被确认为见义勇为的人员，由县级以上人民政府按照《湖南省见义勇为人员奖励和保护条例》的规定给予表彰、奖励。
转引依据与办理记录
-/
def check_d16895b023b7_10 : Rule :=
  ⟨"被确认为见义勇为的人员，由县级以上人民政府", "《湖南省见义勇为人员奖励和保护条例》的规定", "给予表彰、奖励", .direct⟩
theorem rule_d16895b023b7_10 (e : Evidence) :
    documented check_d16895b023b7_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_d16895b023b7_10.matter = .yes ∧
      e.identified check_d16895b023b7_10.basis = .yes ∧ e.fits check_d16895b023b7_10.matter check_d16895b023b7_10.basis = .yes ∧
      condition check_d16895b023b7_10.mode e = true ∧ e.performed check_d16895b023b7_10.basis check_d16895b023b7_10.action = .yes :=
  documented_iff check_d16895b023b7_10 e
example : tests check_d16895b023b7_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
