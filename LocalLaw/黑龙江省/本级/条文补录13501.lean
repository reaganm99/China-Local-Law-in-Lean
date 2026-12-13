import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第二十七条（节选）　对农田水利工程的其他管理和保护措施，依照《中华人民共和国水法》、《黑龙江省水利工程管理条例》等法律、法规执行。
转引依据与办理记录
-/
def check_342de8a767b8_27 : Rule :=
  ⟨"对农田水利工程的其他管理和保护措施，", "《中华人民共和国水法》、《黑龙江省水利工程管理条例》等法律、法规", "执行", .direct⟩
theorem rule_342de8a767b8_27 (e : Evidence) :
    documented check_342de8a767b8_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_342de8a767b8_27.matter = .yes ∧
      e.identified check_342de8a767b8_27.basis = .yes ∧ e.fits check_342de8a767b8_27.matter check_342de8a767b8_27.basis = .yes ∧
      condition check_342de8a767b8_27.mode e = true ∧ e.performed check_342de8a767b8_27.basis check_342de8a767b8_27.action = .yes :=
  documented_iff check_342de8a767b8_27 e
example : tests check_342de8a767b8_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第十六条（节选）　县级以上各级人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_f488c3c61add_16 : Rule :=
  ⟨"县级以上各级人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_f488c3c61add_16 (e : Evidence) :
    documented check_f488c3c61add_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_f488c3c61add_16.matter = .yes ∧
      e.identified check_f488c3c61add_16.basis = .yes ∧ e.fits check_f488c3c61add_16.matter check_f488c3c61add_16.basis = .yes ∧
      condition check_f488c3c61add_16.mode e = true ∧ e.performed check_f488c3c61add_16.basis check_f488c3c61add_16.action = .yes :=
  documented_iff check_f488c3c61add_16 e
example : tests check_f488c3c61add_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第十条（节选）　具体程序由宣誓仪式的组织机关参照本办法制定。
参照依据与可比性记录
-/
def check_eeac87be37d4_10 : Rule :=
  ⟨"具体程序由宣誓仪式的组织机关", "本办法", "制定", .reference⟩
theorem rule_eeac87be37d4_10 (e : Evidence) :
    documented check_eeac87be37d4_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_eeac87be37d4_10.matter = .yes ∧
      e.identified check_eeac87be37d4_10.basis = .yes ∧ e.fits check_eeac87be37d4_10.matter check_eeac87be37d4_10.basis = .yes ∧
      condition check_eeac87be37d4_10.mode e = true ∧ e.performed check_eeac87be37d4_10.basis check_eeac87be37d4_10.action = .yes :=
  documented_iff check_eeac87be37d4_10 e
example : tests check_eeac87be37d4_10 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第二十一条（节选）　文明单位的晋档升级，由本级精神文明建设指导委员会办公室受理申请并初步考核后，向上一级精神文明建设指导委员会办公室提出书面推荐报告，由上一级精神文明建设指导委员会办公室按照本章规定程序组织考核命名。
转引依据与办理记录
-/
def check_199f3cada03f_21 : Rule :=
  ⟨"文明单位的晋档升级，由本级精神文明建设指导委员会办公室受理申请并初步考核后，向上一级精神文明建设指导委员会办公室提出书面推荐报告，由上一级精神文明建设指导委员会办公室", "本章规定程序", "组织考核命名", .direct⟩
theorem rule_199f3cada03f_21 (e : Evidence) :
    documented check_199f3cada03f_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_199f3cada03f_21.matter = .yes ∧
      e.identified check_199f3cada03f_21.basis = .yes ∧ e.fits check_199f3cada03f_21.matter check_199f3cada03f_21.basis = .yes ∧
      condition check_199f3cada03f_21.mode e = true ∧ e.performed check_199f3cada03f_21.basis check_199f3cada03f_21.action = .yes :=
  documented_iff check_199f3cada03f_21 e
example : tests check_199f3cada03f_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十四条（节选）　违反本条例第二十条、二十三条规定的，由水行政主管部门会同环境保护主管部门，依照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_8db6c6f9919e_34 : Rule :=
  ⟨"违反本条例第二十条、二十三条规定的，由水行政主管部门会同环境保护主管部门，", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_8db6c6f9919e_34 (e : Evidence) :
    documented check_8db6c6f9919e_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_8db6c6f9919e_34.matter = .yes ∧
      e.identified check_8db6c6f9919e_34.basis = .yes ∧ e.fits check_8db6c6f9919e_34.matter check_8db6c6f9919e_34.basis = .yes ∧
      condition check_8db6c6f9919e_34.mode e = true ∧ e.performed check_8db6c6f9919e_34.basis check_8db6c6f9919e_34.action = .yes :=
  documented_iff check_8db6c6f9919e_34 e
example : tests check_8db6c6f9919e_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
