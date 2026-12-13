import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第七十三条（节选）　审判人员、检察人员在司法活动中，违反本条例规定，由人民法院、人民检察院按照《中华人民共和国法官法》《中华人民共和国检察官法》以及最高人民法院、最高人民检察院有关规定处理。
转引依据与办理记录
-/
def check_f9422a839238_73 : Rule :=
  ⟨"审判人员、检察人员在司法活动中，违反本条例规定，由人民法院、人民检察院", "《中华人民共和国法官法》《中华人民共和国检察官法》以及最高人民法院、最高人民检察院有关规定", "处理", .direct⟩
theorem rule_f9422a839238_73 (e : Evidence) :
    documented check_f9422a839238_73 e = true ↔ e.sameVersion = true ∧ e.inScope check_f9422a839238_73.matter = .yes ∧
      e.identified check_f9422a839238_73.basis = .yes ∧ e.fits check_f9422a839238_73.matter check_f9422a839238_73.basis = .yes ∧
      condition check_f9422a839238_73.mode e = true ∧ e.performed check_f9422a839238_73.basis check_f9422a839238_73.action = .yes :=
  documented_iff check_f9422a839238_73 e
example : tests check_f9422a839238_73 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十二条（节选）　水土保持方案应当按照《中华人民共和国水土保持法》第十八条的规定和国家有关水土保持的法律法规、技术规范编制。
转引依据与办理记录
-/
def check_57e9a59c4355_12 : Rule :=
  ⟨"水土保持方案应当", "《中华人民共和国水土保持法》第十八条的规定和国家有关水土保持的法律法规、技术规范", "编制", .direct⟩
theorem rule_57e9a59c4355_12 (e : Evidence) :
    documented check_57e9a59c4355_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_57e9a59c4355_12.matter = .yes ∧
      e.identified check_57e9a59c4355_12.basis = .yes ∧ e.fits check_57e9a59c4355_12.matter check_57e9a59c4355_12.basis = .yes ∧
      condition check_57e9a59c4355_12.mode e = true ∧ e.performed check_57e9a59c4355_12.basis check_57e9a59c4355_12.action = .yes :=
  documented_iff check_57e9a59c4355_12 e
example : tests check_57e9a59c4355_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十三条（节选）　发展改革、城乡规划、建设、园林等行政主管部门在审批工程建设项目时，应当按照本规定第十二条规定的标准严格执行。
转引依据与办理记录
-/
def check_a6ecceefda9d_13 : Rule :=
  ⟨"发展改革、城乡规划、建设、园林等行政主管部门在审批工程建设项目时，应当", "本规定第十二条规定的标准", "严格执行", .direct⟩
theorem rule_a6ecceefda9d_13 (e : Evidence) :
    documented check_a6ecceefda9d_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_a6ecceefda9d_13.matter = .yes ∧
      e.identified check_a6ecceefda9d_13.basis = .yes ∧ e.fits check_a6ecceefda9d_13.matter check_a6ecceefda9d_13.basis = .yes ∧
      condition check_a6ecceefda9d_13.mode e = true ∧ e.performed check_a6ecceefda9d_13.basis check_a6ecceefda9d_13.action = .yes :=
  documented_iff check_a6ecceefda9d_13 e
example : tests check_a6ecceefda9d_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第四十五条（节选）　市城市规划区外的各县人民政府所在地的镇和其他建制镇城市规划区范围内的绿化，参照本规定执行。
参照依据与可比性记录
-/
def check_a6ecceefda9d_45 : Rule :=
  ⟨"市城市规划区外的各县人民政府所在地的镇和其他建制镇城市规划区范围内的绿化，", "本规定", "执行", .reference⟩
theorem rule_a6ecceefda9d_45 (e : Evidence) :
    documented check_a6ecceefda9d_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_a6ecceefda9d_45.matter = .yes ∧
      e.identified check_a6ecceefda9d_45.basis = .yes ∧ e.fits check_a6ecceefda9d_45.matter check_a6ecceefda9d_45.basis = .yes ∧
      condition check_a6ecceefda9d_45.mode e = true ∧ e.performed check_a6ecceefda9d_45.basis check_a6ecceefda9d_45.action = .yes :=
  documented_iff check_a6ecceefda9d_45 e
example : tests check_a6ecceefda9d_45 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第二十八条（节选）　划定城市防洪工程设施管理范围内的土地，应当依照土地管理的法律、法规办理有关手续。
转引依据与办理记录
-/
def check_0baf3510cd0c_28 : Rule :=
  ⟨"划定城市防洪工程设施管理范围内的土地，应当", "土地管理的法律、法规", "办理有关手续", .direct⟩
theorem rule_0baf3510cd0c_28 (e : Evidence) :
    documented check_0baf3510cd0c_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_0baf3510cd0c_28.matter = .yes ∧
      e.identified check_0baf3510cd0c_28.basis = .yes ∧ e.fits check_0baf3510cd0c_28.matter check_0baf3510cd0c_28.basis = .yes ∧
      condition check_0baf3510cd0c_28.mode e = true ∧ e.performed check_0baf3510cd0c_28.basis check_0baf3510cd0c_28.action = .yes :=
  documented_iff check_0baf3510cd0c_28 e
example : tests check_0baf3510cd0c_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第三十六条（节选）　堤防沿线的单位和个人，在汛期应当按照城市防汛指挥机构划定的责任范围依法承担防洪任务。
转引依据与办理记录
-/
def check_0baf3510cd0c_36 : Rule :=
  ⟨"堤防沿线的单位和个人，在汛期应当", "城市防汛指挥机构划定的责任范围", "依法承担防洪任务", .direct⟩
theorem rule_0baf3510cd0c_36 (e : Evidence) :
    documented check_0baf3510cd0c_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_0baf3510cd0c_36.matter = .yes ∧
      e.identified check_0baf3510cd0c_36.basis = .yes ∧ e.fits check_0baf3510cd0c_36.matter check_0baf3510cd0c_36.basis = .yes ∧
      condition check_0baf3510cd0c_36.mode e = true ∧ e.performed check_0baf3510cd0c_36.basis check_0baf3510cd0c_36.action = .yes :=
  documented_iff check_0baf3510cd0c_36 e
example : tests check_0baf3510cd0c_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第十五条（节选）　具体办法按照国家和省有关规定执行。
转引依据与办理记录
-/
def check_4731334622b0_15 : Rule :=
  ⟨"具体办法", "国家和省有关规定", "执行", .direct⟩
theorem rule_4731334622b0_15 (e : Evidence) :
    documented check_4731334622b0_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_4731334622b0_15.matter = .yes ∧
      e.identified check_4731334622b0_15.basis = .yes ∧ e.fits check_4731334622b0_15.matter check_4731334622b0_15.basis = .yes ∧
      condition check_4731334622b0_15.mode e = true ∧ e.performed check_4731334622b0_15.basis check_4731334622b0_15.action = .yes :=
  documented_iff check_4731334622b0_15 e
example : tests check_4731334622b0_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四十七条（节选）　各县的市政工程设施管理参照本条例执行。
参照依据与可比性记录
-/
def check_626236e74fa5_47 : Rule :=
  ⟨"各县的市政工程设施管理", "本条例", "执行", .reference⟩
theorem rule_626236e74fa5_47 (e : Evidence) :
    documented check_626236e74fa5_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_626236e74fa5_47.matter = .yes ∧
      e.identified check_626236e74fa5_47.basis = .yes ∧ e.fits check_626236e74fa5_47.matter check_626236e74fa5_47.basis = .yes ∧
      condition check_626236e74fa5_47.mode e = true ∧ e.performed check_626236e74fa5_47.basis check_626236e74fa5_47.action = .yes :=
  documented_iff check_626236e74fa5_47 e
example : tests check_626236e74fa5_47 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十九条（节选）　华侨、港澳台同胞、外国人的殡葬事宜以及国际间运送遗体、殡仪活动，按照国家有关规定执行。
转引依据与办理记录
-/
def check_0929beb286f5_49 : Rule :=
  ⟨"华侨、港澳台同胞、外国人的殡葬事宜以及国际间运送遗体、殡仪活动，", "国家有关规定", "执行", .direct⟩
theorem rule_0929beb286f5_49 (e : Evidence) :
    documented check_0929beb286f5_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_0929beb286f5_49.matter = .yes ∧
      e.identified check_0929beb286f5_49.basis = .yes ∧ e.fits check_0929beb286f5_49.matter check_0929beb286f5_49.basis = .yes ∧
      condition check_0929beb286f5_49.mode e = true ∧ e.performed check_0929beb286f5_49.basis check_0929beb286f5_49.action = .yes :=
  documented_iff check_0929beb286f5_49 e
example : tests check_0929beb286f5_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第三十四条（节选）　机关、团体、企事业单位及其他组织见义勇为行为的奖励和保护参照本条例执行。
参照依据与可比性记录
-/
def check_9d688e19a9fb_34 : Rule :=
  ⟨"机关、团体、企事业单位及其他组织见义勇为行为的奖励和保护", "本条例", "执行", .reference⟩
theorem rule_9d688e19a9fb_34 (e : Evidence) :
    documented check_9d688e19a9fb_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_9d688e19a9fb_34.matter = .yes ∧
      e.identified check_9d688e19a9fb_34.basis = .yes ∧ e.fits check_9d688e19a9fb_34.matter check_9d688e19a9fb_34.basis = .yes ∧
      condition check_9d688e19a9fb_34.mode e = true ∧ e.performed check_9d688e19a9fb_34.basis check_9d688e19a9fb_34.action = .yes :=
  documented_iff check_9d688e19a9fb_34 e
example : tests check_9d688e19a9fb_34 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第二十三条（节选）　轨道交通工程完工后，轨道交通经营单位应当按照设计标准和国家有关规定组织工程验收，并进行不少于三个月的不载客试运行。
转引依据与办理记录
-/
def check_28c96519ed73_23 : Rule :=
  ⟨"轨道交通工程完工后，轨道交通经营单位应当", "设计标准和国家有关规定", "组织工程验收，并进行不少于三个月的不载客试运行", .direct⟩
theorem rule_28c96519ed73_23 (e : Evidence) :
    documented check_28c96519ed73_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_28c96519ed73_23.matter = .yes ∧
      e.identified check_28c96519ed73_23.basis = .yes ∧ e.fits check_28c96519ed73_23.matter check_28c96519ed73_23.basis = .yes ∧
      condition check_28c96519ed73_23.mode e = true ∧ e.performed check_28c96519ed73_23.basis check_28c96519ed73_23.action = .yes :=
  documented_iff check_28c96519ed73_23 e
example : tests check_28c96519ed73_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十五条（节选）　在保护区内挖砂取土、牵线挂灯或者设置广告牌、指路牌、告示牌等设施的，应当经管理机构同意，并且按照有关规定办理审批手续。
转引依据与办理记录
-/
def check_69694ad9599f_15 : Rule :=
  ⟨"在保护区内挖砂取土、牵线挂灯或者设置广告牌、指路牌、告示牌等设施的，应当经管理机构同意，并且", "有关规定", "办理审批手续", .direct⟩
theorem rule_69694ad9599f_15 (e : Evidence) :
    documented check_69694ad9599f_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_69694ad9599f_15.matter = .yes ∧
      e.identified check_69694ad9599f_15.basis = .yes ∧ e.fits check_69694ad9599f_15.matter check_69694ad9599f_15.basis = .yes ∧
      condition check_69694ad9599f_15.mode e = true ∧ e.performed check_69694ad9599f_15.basis check_69694ad9599f_15.action = .yes :=
  documented_iff check_69694ad9599f_15 e
example : tests check_69694ad9599f_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十五条（节选）　在高新技术企业工作的回国留学人员，可以按照本市规定参加社会保险，其连续工龄视同社会保险的缴费年限。
转引依据与办理记录
-/
def check_047e107cf487_25 : Rule :=
  ⟨"在高新技术企业工作的回国留学人员，可以", "本市规定", "参加社会保险，其连续工龄视同社会保险的缴费年限", .direct⟩
theorem rule_047e107cf487_25 (e : Evidence) :
    documented check_047e107cf487_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_047e107cf487_25.matter = .yes ∧
      e.identified check_047e107cf487_25.basis = .yes ∧ e.fits check_047e107cf487_25.matter check_047e107cf487_25.basis = .yes ∧
      condition check_047e107cf487_25.mode e = true ∧ e.performed check_047e107cf487_25.basis check_047e107cf487_25.action = .yes :=
  documented_iff check_047e107cf487_25 e
example : tests check_047e107cf487_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十八条（节选）　在高新区工作的专业技术人员可按照有关规定申报专业技术职务任职资格。
转引依据与办理记录
-/
def check_047e107cf487_28 : Rule :=
  ⟨"在高新区工作的专业技术人员可", "有关规定", "申报专业技术职务任职资格", .direct⟩
theorem rule_047e107cf487_28 (e : Evidence) :
    documented check_047e107cf487_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_047e107cf487_28.matter = .yes ∧
      e.identified check_047e107cf487_28.basis = .yes ∧ e.fits check_047e107cf487_28.matter check_047e107cf487_28.basis = .yes ∧
      condition check_047e107cf487_28.mode e = true ∧ e.performed check_047e107cf487_28.basis check_047e107cf487_28.action = .yes :=
  documented_iff check_047e107cf487_28 e
example : tests check_047e107cf487_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
