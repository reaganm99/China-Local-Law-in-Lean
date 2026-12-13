import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第四十一条（节选）　西宁市、海东市、各自治州、县(市、区)人大常委会任免国家机关工作人员，参照本办法执行。
参照依据与可比性记录
-/
def check_68dd06430c95_41 : Rule :=
  ⟨"西宁市、海东市、各自治州、县(市、区)人大常委会任免国家机关工作人员，", "本办法", "执行", .reference⟩
theorem rule_68dd06430c95_41 (e : Evidence) :
    documented check_68dd06430c95_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_68dd06430c95_41.matter = .yes ∧
      e.identified check_68dd06430c95_41.basis = .yes ∧ e.fits check_68dd06430c95_41.matter check_68dd06430c95_41.basis = .yes ∧
      condition check_68dd06430c95_41.mode e = true ∧ e.performed check_68dd06430c95_41.basis check_68dd06430c95_41.action = .yes :=
  documented_iff check_68dd06430c95_41 e
example : tests check_68dd06430c95_41 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第九条（节选）　地震安全性评价单位对建设工程进行地震安全性评价后，应当按照有关规定和技术标准编制地震安全性评价报告，并对地震安全性评价报告的质量负责。
转引依据与办理记录
-/
def check_7fb85d647a08_9 : Rule :=
  ⟨"地震安全性评价单位对建设工程进行地震安全性评价后，应当", "有关规定和技术标准", "编制地震安全性评价报告，并对地震安全性评价报告的质量负责", .direct⟩
theorem rule_7fb85d647a08_9 (e : Evidence) :
    documented check_7fb85d647a08_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_7fb85d647a08_9.matter = .yes ∧
      e.identified check_7fb85d647a08_9.basis = .yes ∧ e.fits check_7fb85d647a08_9.matter check_7fb85d647a08_9.basis = .yes ∧
      condition check_7fb85d647a08_9.mode e = true ∧ e.performed check_7fb85d647a08_9.basis check_7fb85d647a08_9.action = .yes :=
  documented_iff check_7fb85d647a08_9 e
example : tests check_7fb85d647a08_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第十二条（节选）　建设单位、勘察单位、设计单位、施工单位、工程监理单位，应当按照抗震设防要求和有关工程建设强制性标准，保证建设工程的抗震设防质量。
转引依据与办理记录
-/
def check_7fb85d647a08_12 : Rule :=
  ⟨"建设单位、勘察单位、设计单位、施工单位、工程监理单位，应当", "抗震设防要求和有关工程建设强制性标准", "保证建设工程的抗震设防质量", .direct⟩
theorem rule_7fb85d647a08_12 (e : Evidence) :
    documented check_7fb85d647a08_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_7fb85d647a08_12.matter = .yes ∧
      e.identified check_7fb85d647a08_12.basis = .yes ∧ e.fits check_7fb85d647a08_12.matter check_7fb85d647a08_12.basis = .yes ∧
      condition check_7fb85d647a08_12.mode e = true ∧ e.performed check_7fb85d647a08_12.basis check_7fb85d647a08_12.action = .yes :=
  documented_iff check_7fb85d647a08_12 e
example : tests check_7fb85d647a08_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第五十条（节选）　报告或者举报事项经查证属实的，依照有关规定给予奖励。
转引依据与办理记录
-/
def check_4a0c77326696_50 : Rule :=
  ⟨"报告或者举报事项经查证属实的，", "有关规定", "给予奖励", .direct⟩
theorem rule_4a0c77326696_50 (e : Evidence) :
    documented check_4a0c77326696_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_4a0c77326696_50.matter = .yes ∧
      e.identified check_4a0c77326696_50.basis = .yes ∧ e.fits check_4a0c77326696_50.matter check_4a0c77326696_50.basis = .yes ∧
      condition check_4a0c77326696_50.mode e = true ∧ e.performed check_4a0c77326696_50.basis check_4a0c77326696_50.action = .yes :=
  documented_iff check_4a0c77326696_50 e
example : tests check_4a0c77326696_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第十四条（节选）　本省出席全国人民代表大会代表的名额，按照全国人民代表大会常务委员会的决定执行。
转引依据与办理记录
-/
def check_3f133be2ef77_14 : Rule :=
  ⟨"本省出席全国人民代表大会代表的名额，", "全国人民代表大会常务委员会的决定", "执行", .direct⟩
theorem rule_3f133be2ef77_14 (e : Evidence) :
    documented check_3f133be2ef77_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_3f133be2ef77_14.matter = .yes ∧
      e.identified check_3f133be2ef77_14.basis = .yes ∧ e.fits check_3f133be2ef77_14.matter check_3f133be2ef77_14.basis = .yes ∧
      condition check_3f133be2ef77_14.mode e = true ∧ e.performed check_3f133be2ef77_14.basis check_3f133be2ef77_14.action = .yes :=
  documented_iff check_3f133be2ef77_14 e
example : tests check_3f133be2ef77_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第二十条（节选）　县级以上人民政府林业草原主管部门会同有关部门每五年进行一次草原生态及基本状况调查，建立草原资源档案和数据库，并依据国家草原等级评定标准对草原进行评等定级。
转引依据与办理记录
-/
def check_d4ff5d87c899_20 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门会同有关部门每五年进行一次草原生态及基本状况调查，建立草原资源档案和数据库，并", "国家草原等级评定标准", "对草原进行评等定级", .direct⟩
theorem rule_d4ff5d87c899_20 (e : Evidence) :
    documented check_d4ff5d87c899_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4ff5d87c899_20.matter = .yes ∧
      e.identified check_d4ff5d87c899_20.basis = .yes ∧ e.fits check_d4ff5d87c899_20.matter check_d4ff5d87c899_20.basis = .yes ∧
      condition check_d4ff5d87c899_20.mode e = true ∧ e.performed check_d4ff5d87c899_20.basis check_d4ff5d87c899_20.action = .yes :=
  documented_iff check_d4ff5d87c899_20 e
example : tests check_d4ff5d87c899_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十七条（节选）　在草原上从事采土、采砂、采石等作业活动，应当报县级人民政府林业草原主管部门批准，并依据国家和省有关规定向草原承包经营者给予补偿。
转引依据与办理记录
-/
def check_d4ff5d87c899_47 : Rule :=
  ⟨"在草原上从事采土、采砂、采石等作业活动，应当报县级人民政府林业草原主管部门批准，并", "国家和省有关规定", "向草原承包经营者给予补偿", .direct⟩
theorem rule_d4ff5d87c899_47 (e : Evidence) :
    documented check_d4ff5d87c899_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4ff5d87c899_47.matter = .yes ∧
      e.identified check_d4ff5d87c899_47.basis = .yes ∧ e.fits check_d4ff5d87c899_47.matter check_d4ff5d87c899_47.basis = .yes ∧
      condition check_d4ff5d87c899_47.mode e = true ∧ e.performed check_d4ff5d87c899_47.basis check_d4ff5d87c899_47.action = .yes :=
  documented_iff check_d4ff5d87c899_47 e
example : tests check_d4ff5d87c899_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十五条（节选）　货运经营者与货物托运人应当按照《中华人民共和国合同法》的规定签订货物运输合同。
转引依据与办理记录
-/
def check_2b44766a6920_25 : Rule :=
  ⟨"货运经营者与货物托运人应当", "《中华人民共和国合同法》的规定", "签订货物运输合同", .direct⟩
theorem rule_2b44766a6920_25 (e : Evidence) :
    documented check_2b44766a6920_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_2b44766a6920_25.matter = .yes ∧
      e.identified check_2b44766a6920_25.basis = .yes ∧ e.fits check_2b44766a6920_25.matter check_2b44766a6920_25.basis = .yes ∧
      condition check_2b44766a6920_25.mode e = true ∧ e.performed check_2b44766a6920_25.basis check_2b44766a6920_25.action = .yes :=
  documented_iff check_2b44766a6920_25 e
example : tests check_2b44766a6920_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第三十八条（节选）　申请从事道路运输站（场）经营、机动车维修经营、机动车驾驶员培训的，应当按照《道路运输条例》规定的条件、程序办理有关许可手续。
转引依据与办理记录
-/
def check_2b44766a6920_38 : Rule :=
  ⟨"申请从事道路运输站（场）经营、机动车维修经营、机动车驾驶员培训的，应当", "《道路运输条例》规定的条件、程序", "办理有关许可手续", .direct⟩
theorem rule_2b44766a6920_38 (e : Evidence) :
    documented check_2b44766a6920_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_2b44766a6920_38.matter = .yes ∧
      e.identified check_2b44766a6920_38.basis = .yes ∧ e.fits check_2b44766a6920_38.matter check_2b44766a6920_38.basis = .yes ∧
      condition check_2b44766a6920_38.mode e = true ∧ e.performed check_2b44766a6920_38.basis check_2b44766a6920_38.action = .yes :=
  documented_iff check_2b44766a6920_38 e
example : tests check_2b44766a6920_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
