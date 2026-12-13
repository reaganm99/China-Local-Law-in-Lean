import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第四条（节选）　继续教育中的学历教育、教师的培训依照有关法律、法规执行。
转引依据与办理记录
-/
def check_b2caf5d37421_4 : Rule :=
  ⟨"继续教育中的学历教育、教师的培训", "有关法律、法规", "执行", .direct⟩
theorem rule_b2caf5d37421_4 (e : Evidence) :
    documented check_b2caf5d37421_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_b2caf5d37421_4.matter = .yes ∧
      e.identified check_b2caf5d37421_4.basis = .yes ∧ e.fits check_b2caf5d37421_4.matter check_b2caf5d37421_4.basis = .yes ∧
      condition check_b2caf5d37421_4.mode e = true ∧ e.performed check_b2caf5d37421_4.basis check_b2caf5d37421_4.action = .yes :=
  documented_iff check_b2caf5d37421_4 e
example : tests check_b2caf5d37421_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第二十九条（节选）　对违反本条例规定的行为，依照相关法律、法规的规定予以处理。
转引依据与办理记录
-/
def check_600ca6f4045e_29 : Rule :=
  ⟨"对违反本条例规定的行为，", "相关法律、法规的规定", "予以处理", .direct⟩
theorem rule_600ca6f4045e_29 (e : Evidence) :
    documented check_600ca6f4045e_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_600ca6f4045e_29.matter = .yes ∧
      e.identified check_600ca6f4045e_29.basis = .yes ∧ e.fits check_600ca6f4045e_29.matter check_600ca6f4045e_29.basis = .yes ∧
      condition check_600ca6f4045e_29.mode e = true ∧ e.performed check_600ca6f4045e_29.basis check_600ca6f4045e_29.action = .yes :=
  documented_iff check_600ca6f4045e_29 e
example : tests check_600ca6f4045e_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第十六条（节选）　上述重大事项的批准或者决定，国有资产监督管理机构和国家出资企业应当按照法律、法规和企业章程规定的权限和程序执行。
转引依据与办理记录
-/
def check_d4ffc7ba2a70_16 : Rule :=
  ⟨"上述重大事项的批准或者决定，国有资产监督管理机构和国家出资企业应当", "法律、法规和企业章程规定的权限和程序", "执行", .direct⟩
theorem rule_d4ffc7ba2a70_16 (e : Evidence) :
    documented check_d4ffc7ba2a70_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4ffc7ba2a70_16.matter = .yes ∧
      e.identified check_d4ffc7ba2a70_16.basis = .yes ∧ e.fits check_d4ffc7ba2a70_16.matter check_d4ffc7ba2a70_16.basis = .yes ∧
      condition check_d4ffc7ba2a70_16.mode e = true ∧ e.performed check_d4ffc7ba2a70_16.basis check_d4ffc7ba2a70_16.action = .yes :=
  documented_iff check_d4ffc7ba2a70_16 e
example : tests check_d4ffc7ba2a70_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十一条（节选）　农业技术推广活动应严格按照试验(区域试验、生产试验)、示范、培训、推广的程序进行，贯彻执行技术标准或规程，保证推广工作的质量。
转引依据与办理记录
-/
def check_207bebde888f_21 : Rule :=
  ⟨"农业技术推广活动应严格", "试验(区域试验、生产试验)、示范、培训、推广的程序", "进行，贯彻执行技术标准或规程，保证推广工作的质量", .direct⟩
theorem rule_207bebde888f_21 (e : Evidence) :
    documented check_207bebde888f_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_207bebde888f_21.matter = .yes ∧
      e.identified check_207bebde888f_21.basis = .yes ∧ e.fits check_207bebde888f_21.matter check_207bebde888f_21.basis = .yes ∧
      condition check_207bebde888f_21.mode e = true ∧ e.performed check_207bebde888f_21.basis check_207bebde888f_21.action = .yes :=
  documented_iff check_207bebde888f_21 e
example : tests check_207bebde888f_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第十九条（节选）　县级以上人民政府有关部门及其工作人员不履行本条例规定职责的，由主管机关按照有关规定，对直接负责的主管人员和其他直接责任人员给予批评教育或者处分。
转引依据与办理记录
-/
def check_fedf9fe73e64_19 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员不履行本条例规定职责的，由主管机关", "有关规定", "对直接负责的主管人员和其他直接责任人员给予批评教育或者处分", .direct⟩
theorem rule_fedf9fe73e64_19 (e : Evidence) :
    documented check_fedf9fe73e64_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_fedf9fe73e64_19.matter = .yes ∧
      e.identified check_fedf9fe73e64_19.basis = .yes ∧ e.fits check_fedf9fe73e64_19.matter check_fedf9fe73e64_19.basis = .yes ∧
      condition check_fedf9fe73e64_19.mode e = true ∧ e.performed check_fedf9fe73e64_19.basis check_fedf9fe73e64_19.action = .yes :=
  documented_iff check_fedf9fe73e64_19 e
example : tests check_fedf9fe73e64_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第六十二条（节选）　经批准设立的其他教育培训机构的安全工作，参照本条例执行。
参照依据与可比性记录
-/
def check_a9a199b748f7_62 : Rule :=
  ⟨"经批准设立的其他教育培训机构的安全工作，", "本条例", "执行", .reference⟩
theorem rule_a9a199b748f7_62 (e : Evidence) :
    documented check_a9a199b748f7_62 e = true ↔ e.sameVersion = true ∧ e.inScope check_a9a199b748f7_62.matter = .yes ∧
      e.identified check_a9a199b748f7_62.basis = .yes ∧ e.fits check_a9a199b748f7_62.matter check_a9a199b748f7_62.basis = .yes ∧
      condition check_a9a199b748f7_62.mode e = true ∧ e.performed check_a9a199b748f7_62.basis check_a9a199b748f7_62.action = .yes :=
  documented_iff check_a9a199b748f7_62 e
example : tests check_a9a199b748f7_62 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第八条（节选）　各级归国华侨联合会按照其章程开展活动，维护归侨、侨眷的合法权益。
转引依据与办理记录
-/
def check_91da483a32ec_8 : Rule :=
  ⟨"各级归国华侨联合会", "其章程", "开展活动，维护归侨、侨眷的合法权益", .direct⟩
theorem rule_91da483a32ec_8 (e : Evidence) :
    documented check_91da483a32ec_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_91da483a32ec_8.matter = .yes ∧
      e.identified check_91da483a32ec_8.basis = .yes ∧ e.fits check_91da483a32ec_8.matter check_91da483a32ec_8.basis = .yes ∧
      condition check_91da483a32ec_8.mode e = true ∧ e.performed check_91da483a32ec_8.basis check_91da483a32ec_8.action = .yes :=
  documented_iff check_91da483a32ec_8 e
example : tests check_91da483a32ec_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
