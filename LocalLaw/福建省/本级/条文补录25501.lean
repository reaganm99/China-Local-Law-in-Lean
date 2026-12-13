import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第五条（节选）　所有权人应当按照有关法律、法规的规定
明示依据与义务适用事项
-/
def check_1a48c0d79d73_5 : Rule :=
  ⟨"所有权人", "有关法律、法规的规定", "应当按照", .direct⟩
theorem rule_1a48c0d79d73_5 (e : Evidence) :
    documented check_1a48c0d79d73_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_1a48c0d79d73_5.matter = .yes ∧
      e.identified check_1a48c0d79d73_5.basis = .yes ∧ e.fits check_1a48c0d79d73_5.matter check_1a48c0d79d73_5.basis = .yes ∧
      condition check_1a48c0d79d73_5.mode e = true ∧ e.performed check_1a48c0d79d73_5.basis check_1a48c0d79d73_5.action = .yes :=
  documented_iff check_1a48c0d79d73_5 e
example : tests check_1a48c0d79d73_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第十五条（节选）　人民法院、人民检察院和公安、司法行政等部门应当按照法定职责分工
明示依据与义务适用事项
-/
def check_e28281b09d7b_15 : Rule :=
  ⟨"人民法院、人民检察院和公安、司法行政等部门", "法定职责分工", "应当按照", .direct⟩
theorem rule_e28281b09d7b_15 (e : Evidence) :
    documented check_e28281b09d7b_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_e28281b09d7b_15.matter = .yes ∧
      e.identified check_e28281b09d7b_15.basis = .yes ∧ e.fits check_e28281b09d7b_15.matter check_e28281b09d7b_15.basis = .yes ∧
      condition check_e28281b09d7b_15.mode e = true ∧ e.performed check_e28281b09d7b_15.basis check_e28281b09d7b_15.action = .yes :=
  documented_iff check_e28281b09d7b_15 e
example : tests check_e28281b09d7b_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第五十四条（节选）　应急管理部门和消防救援机构应当按照国家有关规定
明示依据与义务适用事项
-/
def check_ef8e53219b83_54 : Rule :=
  ⟨"应急管理部门和消防救援机构", "国家有关规定", "应当按照", .direct⟩
theorem rule_ef8e53219b83_54 (e : Evidence) :
    documented check_ef8e53219b83_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_ef8e53219b83_54.matter = .yes ∧
      e.identified check_ef8e53219b83_54.basis = .yes ∧ e.fits check_ef8e53219b83_54.matter check_ef8e53219b83_54.basis = .yes ∧
      condition check_ef8e53219b83_54.mode e = true ∧ e.performed check_ef8e53219b83_54.basis check_ef8e53219b83_54.action = .yes :=
  documented_iff check_ef8e53219b83_54 e
example : tests check_ef8e53219b83_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第二条（节选）　在本省辖区内从事采捕、引进、收购、运输、销售和繁殖、培育重要水生动物苗种、亲体活动的，必须遵守本条例
明示的遵守事项与依据
-/
def check_5620425e5eb3_2 : Rule :=
  ⟨"在本省辖区内从事采捕、引进、收购、运输、销售和繁殖、培育重要水生动物苗种、亲体活动的，", "本条例", "必须遵守", .direct⟩
theorem rule_5620425e5eb3_2 (e : Evidence) :
    documented check_5620425e5eb3_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_5620425e5eb3_2.matter = .yes ∧
      e.identified check_5620425e5eb3_2.basis = .yes ∧ e.fits check_5620425e5eb3_2.matter check_5620425e5eb3_2.basis = .yes ∧
      condition check_5620425e5eb3_2.mode e = true ∧ e.performed check_5620425e5eb3_2.basis check_5620425e5eb3_2.action = .yes :=
  documented_iff check_5620425e5eb3_2 e
example : tests check_5620425e5eb3_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
