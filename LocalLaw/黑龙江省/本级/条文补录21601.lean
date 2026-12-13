import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第九条（节选）　监督抽查所需经费由财政纳入预算拨款解决，统一监督检查、定期监督检查所需检验费用，按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_d5e72f3df432_9 : Rule :=
  ⟨"监督抽查所需经费由财政纳入预算拨款解决，统一监督检查、定期监督检查所需检验费用，", "国家有关规定", "执行", .direct⟩
theorem rule_d5e72f3df432_9 (e : Evidence) :
    documented check_d5e72f3df432_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5e72f3df432_9.matter = .yes ∧
      e.identified check_d5e72f3df432_9.basis = .yes ∧ e.fits check_d5e72f3df432_9.matter check_d5e72f3df432_9.basis = .yes ∧
      condition check_d5e72f3df432_9.mode e = true ∧ e.performed check_d5e72f3df432_9.basis check_d5e72f3df432_9.action = .yes :=
  documented_iff check_d5e72f3df432_9 e
example : tests check_d5e72f3df432_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第十一条（节选）　省人大常委会机关各有关部门要按照分工，做好公民旁听省人大常委会会议的各项服务工作。
明确转引的办理依据及事项
-/
def check_1dfa7aa0849b_11 : Rule :=
  ⟨"省人大常委会机关各有关部门要", "照分工", "做好公民旁听省人大常委会会议的各项服务工作", .direct⟩
theorem rule_1dfa7aa0849b_11 (e : Evidence) :
    documented check_1dfa7aa0849b_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_1dfa7aa0849b_11.matter = .yes ∧
      e.identified check_1dfa7aa0849b_11.basis = .yes ∧ e.fits check_1dfa7aa0849b_11.matter check_1dfa7aa0849b_11.basis = .yes ∧
      condition check_1dfa7aa0849b_11.mode e = true ∧ e.performed check_1dfa7aa0849b_11.basis check_1dfa7aa0849b_11.action = .yes :=
  documented_iff check_1dfa7aa0849b_11 e
example : tests check_1dfa7aa0849b_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二十四条（节选）　在水域、城市公共场所、乡村以及野外环境发现死亡动物的收集处理按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_d327951cded6_24 : Rule :=
  ⟨"在水域、城市公共场所、乡村以及野外环境发现死亡动物的收集处理", "国家有关规定", "执行", .direct⟩
theorem rule_d327951cded6_24 (e : Evidence) :
    documented check_d327951cded6_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_d327951cded6_24.matter = .yes ∧
      e.identified check_d327951cded6_24.basis = .yes ∧ e.fits check_d327951cded6_24.matter check_d327951cded6_24.basis = .yes ∧
      condition check_d327951cded6_24.mode e = true ∧ e.performed check_d327951cded6_24.basis check_d327951cded6_24.action = .yes :=
  documented_iff check_d327951cded6_24 e
example : tests check_d327951cded6_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第三十二条（节选）　城乡教育事业费附加，按国家规定征收。
明确转引的办理依据及事项
-/
def check_32b7abce4e02_32 : Rule :=
  ⟨"城乡教育事业费附加，", "国家规定", "征收", .direct⟩
theorem rule_32b7abce4e02_32 (e : Evidence) :
    documented check_32b7abce4e02_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_32b7abce4e02_32.matter = .yes ∧
      e.identified check_32b7abce4e02_32.basis = .yes ∧ e.fits check_32b7abce4e02_32.matter check_32b7abce4e02_32.basis = .yes ∧
      condition check_32b7abce4e02_32.mode e = true ∧ e.performed check_32b7abce4e02_32.basis check_32b7abce4e02_32.action = .yes :=
  documented_iff check_32b7abce4e02_32 e
example : tests check_32b7abce4e02_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三十条（节选）　对注册会计师协会按照其章程履行情况进行监督。
明确转引的办理依据及事项
-/
def check_b8b5bce993c6_30 : Rule :=
  ⟨"对注册会计师协会", "其章程", "履行情况进行监督", .direct⟩
theorem rule_b8b5bce993c6_30 (e : Evidence) :
    documented check_b8b5bce993c6_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_b8b5bce993c6_30.matter = .yes ∧
      e.identified check_b8b5bce993c6_30.basis = .yes ∧ e.fits check_b8b5bce993c6_30.matter check_b8b5bce993c6_30.basis = .yes ∧
      condition check_b8b5bce993c6_30.mode e = true ∧ e.performed check_b8b5bce993c6_30.basis check_b8b5bce993c6_30.action = .yes :=
  documented_iff check_b8b5bce993c6_30 e
example : tests check_b8b5bce993c6_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十八条（节选）　对在无偿献血工作中做出显著成绩的单位和个人按国家或省有关规定奖励。
明确转引的办理依据及事项
-/
def check_0bad8bc0616e_38 : Rule :=
  ⟨"对在无偿献血工作中做出显著成绩的单位和个人", "国家或省有关规定", "奖励", .direct⟩
theorem rule_0bad8bc0616e_38 (e : Evidence) :
    documented check_0bad8bc0616e_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_0bad8bc0616e_38.matter = .yes ∧
      e.identified check_0bad8bc0616e_38.basis = .yes ∧ e.fits check_0bad8bc0616e_38.matter check_0bad8bc0616e_38.basis = .yes ∧
      condition check_0bad8bc0616e_38.mode e = true ∧ e.performed check_0bad8bc0616e_38.basis check_0bad8bc0616e_38.action = .yes :=
  documented_iff check_0bad8bc0616e_38 e
example : tests check_0bad8bc0616e_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
