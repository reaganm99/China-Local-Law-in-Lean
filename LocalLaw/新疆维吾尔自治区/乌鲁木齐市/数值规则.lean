import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文
第八条　禁止吸烟公共场所的经营、管理单位违反本规定第五条的，由卫生行政主管机关给予警告，责令限期改正；逾期不改正的，处以500元以上2000元以下的罚款。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def fine_4028abcc6127779301612856d4091622 := inBand 50000 200000
theorem rule_4028abcc6127779301612856d4091622 (fen : Nat) :
    fine_4028abcc6127779301612856d4091622 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc6127779301612856d4091622 49999, fine_4028abcc6127779301612856d4091622 50000, fine_4028abcc6127779301612856d4091622 200000, fine_4028abcc6127779301612856d4091622 200001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文
第十一条　公共场所的经营、管理单位违反本规定，由公安机关给予警告、责令限期改正；逾期不改正的，处以2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def fine_4028abcc612777930161281f2bd86095 := inBand 200000 500000
theorem rule_4028abcc612777930161281f2bd86095 (fen : Nat) :
    fine_4028abcc612777930161281f2bd86095 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc612777930161281f2bd86095 199999, fine_4028abcc612777930161281f2bd86095 200000, fine_4028abcc612777930161281f2bd86095 500000, fine_4028abcc612777930161281f2bd86095 500001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文
第十七条　违反本条例第八条第七项的，由城市管理行政综合执法机关对个人处五十元以上二百元以下罚款；对张贴、发放组织者处三万元罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8080816eea6bee016f0cd8d35a63ab := inBand 5000 20000
theorem rule_ff8080816eea6bee016f0cd8d35a63ab (fen : Nat) :
    fine_ff8080816eea6bee016f0cd8d35a63ab fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816eea6bee016f0cd8d35a63ab 4999, fine_ff8080816eea6bee016f0cd8d35a63ab 5000, fine_ff8080816eea6bee016f0cd8d35a63ab 20000, fine_ff8080816eea6bee016f0cd8d35a63ab 20001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文
第三十条　收容的犬只自被收容之日起三十日内无人领养的，视为无主犬只，由犬只收容场所按照有关规定处理。
期限余量 · 「自被收容之日起三十日内」
-/
def left_ff8080816f21a161016f22608e380564 := remaining .day 30
theorem rule_ff8080816f21a161016f22608e380564 (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f22608e380564 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816f21a161016f22608e380564 .day 29, left_ff8080816f21a161016f22608e380564 .day 30, left_ff8080816f21a161016f22608e380564 .day 31, left_ff8080816f21a161016f22608e380564 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文
第二十五条　决算经市人大常委会批准后，市财政局应当在二十日内向本级各部门批复决算。各部门应当在接到市财政局批复的本部门决算后十五日内向所属单位批复决算。
期限余量 · 「二十日内」
-/
def left_4028abcc612777930161281fb4246131 := remaining .day 20
theorem rule_4028abcc612777930161281fb4246131 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281fb4246131 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161281fb4246131 .day 19, left_4028abcc612777930161281fb4246131 .day 20, left_4028abcc612777930161281fb4246131 .day 21, left_4028abcc612777930161281fb4246131 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文
第三十一条　违反本条例第二十四条规定，实施危害管廊安全行为的，由城市管理主管部门责令限期改正；逾期不改正的，按照下列规定处罚；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）违反第一项的，处三万元以上十万元以下罚款；
（二）违反第二项至四项规定的，对个人处五千元以上一万元以下罚款，对单位处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818345d25801835a3346613fdc := inBand 1000000 3000000
theorem rule_ff8081818345d25801835a3346613fdc (fen : Nat) :
    fine_ff8081818345d25801835a3346613fdc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818345d25801835a3346613fdc 999999, fine_ff8081818345d25801835a3346613fdc 1000000, fine_ff8081818345d25801835a3346613fdc 3000000, fine_ff8081818345d25801835a3346613fdc 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文
第二十条　建设单位或者个人向城乡规划主管部门申请规划许可，应当如实提交有关材料、反映真实情况，对其申报材料的真实性、准确性和合法性负责，并承担相应的法律责任。
城乡规划主管部门应当自受理规划许可申请之日起二十个工作日内审查完毕。对符合发证条件的，核发规划许可证件；对不符合发证条件的，不予核发规划许可证件，并书面说明理由。
城乡规划主管部门在审查建设工程规划许可证申请时，发现申请事项直接关系他人重大利益，且在已经公布的控制性详细规划、修建性详细规划中未明确的，应当在建设工程所涉区域进行公告。申请人、利害关系人享有陈述和申辩权，城乡规划主管部门应当听取申请人、利害关系人的意见。申请人、利害关系人要求听证的，应当依法组织听证。
期限余量 · 「自受理规划许可申请之日起二十个工作日内」
-/
def left_ff8081818cfd7b15018d0c3894e734ea := remaining .workday 20
theorem rule_ff8081818cfd7b15018d0c3894e734ea (used : Nat) :
    (∃ r : Int, left_ff8081818cfd7b15018d0c3894e734ea .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818cfd7b15018d0c3894e734ea .workday 19, left_ff8081818cfd7b15018d0c3894e734ea .workday 20, left_ff8081818cfd7b15018d0c3894e734ea .workday 21, left_ff8081818cfd7b15018d0c3894e734ea .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文
第二十七条　水务、卫生行政主管部门应当按各自职责对城市供水全过程进行水质监测和检查，定期将水质检测结果向社会公布。对用户有关水质的投诉应及时查处，并应自接到投诉之日起十五日内将查处情况反馈投诉人。
期限余量 · 「自接到投诉之日起十五日内」
-/
def left_2c90e5b96c128b4c016d675d45ec2bdb := remaining .day 15
theorem rule_2c90e5b96c128b4c016d675d45ec2bdb (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016d675d45ec2bdb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b96c128b4c016d675d45ec2bdb .day 14, left_2c90e5b96c128b4c016d675d45ec2bdb .day 15, left_2c90e5b96c128b4c016d675d45ec2bdb .day 16, left_2c90e5b96c128b4c016d675d45ec2bdb .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文
第四十三条　损坏环境卫生设施的，由市容环境卫生行政管理部门责令其恢复原状或者赔偿损失，并可处以十元以上一百元以下罚款；盗窃、故意损坏环境卫生设施的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚，构成犯罪的，依法追究刑事责任。
罚款区间 · 「十元以上一百元以下罚款」
-/
def fine_2c90e5ba6a291d8f016d6783950a6079 := inBand 1000 10000
theorem rule_2c90e5ba6a291d8f016d6783950a6079 (fen : Nat) :
    fine_2c90e5ba6a291d8f016d6783950a6079 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 9000 :=
  offset_iff 1000 10000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016d6783950a6079 999, fine_2c90e5ba6a291d8f016d6783950a6079 1000, fine_2c90e5ba6a291d8f016d6783950a6079 10000, fine_2c90e5ba6a291d8f016d6783950a6079 10001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文
第三十三条　排水设施养护维修单位未按规定履行养护维修责任的，由水务行政主管部门责令限期改正，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_2c90e5b96c128b4c016daaa9f59931a5 := inBand 500000 1000000
theorem rule_2c90e5b96c128b4c016daaa9f59931a5 (fen : Nat) :
    fine_2c90e5b96c128b4c016daaa9f59931a5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016daaa9f59931a5 499999, fine_2c90e5b96c128b4c016daaa9f59931a5 500000, fine_2c90e5b96c128b4c016daaa9f59931a5 1000000, fine_2c90e5b96c128b4c016daaa9f59931a5 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文
第二十三条　供热企业拟停业或者歇业的，应当在供热期开始日六个月前提出申请，市城市热力行政主管部门应当自收到申请之日起三十日内作出是否批准的决定。
供热企业在供热期内不得停业、歇业。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_4028abcc6127779301612862217e2136 := remaining .day 30
theorem rule_4028abcc6127779301612862217e2136 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612862217e2136 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612862217e2136 .day 29, left_4028abcc6127779301612862217e2136 .day 30, left_4028abcc6127779301612862217e2136 .day 31, left_4028abcc6127779301612862217e2136 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文
第十八条　城市管理行政综合执法机关查处违法案件时，依法适用简易程序进行处罚的，可以当场作出处罚决定；依法适用一般程序进行处罚的，应当自立案之日起三十日内作出处罚决定；因特殊情况需要延长办案期限的，可以延长三十日。
期限余量 · 「自立案之日起三十日内」
-/
def left_2c90e5ba6a291d8f016daa9e67ff65d9 := remaining .day 30
theorem rule_2c90e5ba6a291d8f016daa9e67ff65d9 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016daa9e67ff65d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba6a291d8f016daa9e67ff65d9 .day 29, left_2c90e5ba6a291d8f016daa9e67ff65d9 .day 30, left_2c90e5ba6a291d8f016daa9e67ff65d9 .day 31, left_2c90e5ba6a291d8f016daa9e67ff65d9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文
第三十条　违反本条例规定，对不服从城市绿地管理单位管理的商业、服务摊点，由乡镇人民政府、街道办事处给予警告，可并处二百元以上一千元以下罚款。情节严重的，可以提请市场监督管理部门依法吊销营业执照。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081818d170bdb018d35d4f059431a := inBand 20000 100000
theorem rule_ff8081818d170bdb018d35d4f059431a (fen : Nat) :
    fine_ff8081818d170bdb018d35d4f059431a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081818d170bdb018d35d4f059431a 19999, fine_ff8081818d170bdb018d35d4f059431a 20000, fine_ff8081818d170bdb018d35d4f059431a 100000, fine_ff8081818d170bdb018d35d4f059431a 100001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文
第二十三条　新建、改建、扩建单位违反本条例未按国家规定建设节约用水设施的，由市节约用水行政管理部门责令改正，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8080816f21a161016f2227791c026b := inBand 1000000 3000000
theorem rule_ff8080816f21a161016f2227791c026b (fen : Nat) :
    fine_ff8080816f21a161016f2227791c026b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816f21a161016f2227791c026b 999999, fine_ff8080816f21a161016f2227791c026b 1000000, fine_ff8080816f21a161016f2227791c026b 3000000, fine_ff8080816f21a161016f2227791c026b 3000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文
第二十条　违反本条例规定，有下列行为之一的，由城市道路行政主管部门责令限期改正。并可处3000元以上一万元以下的罚款；造成损失的应当依法承担赔偿责任：
（一）擅自占用城市道路的；
（二）超重、超高、超长车辆擅自在城市道路上行驶的；
（三）擅自在桥梁或路灯设施上悬挂标语、广告或其他挂浮物的；
（四）挖掘现场未能设置护栏、警示标志等安全防护设施的。
罚款区间 · 「3000元以上一万元以下的罚款」
-/
def fine_4028abcc6127779301612861fc9c2110 := inBand 300000 1000000
theorem rule_4028abcc6127779301612861fc9c2110 (fen : Nat) :
    fine_4028abcc6127779301612861fc9c2110 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612861fc9c2110 299999, fine_4028abcc6127779301612861fc9c2110 300000, fine_4028abcc6127779301612861fc9c2110 1000000, fine_4028abcc6127779301612861fc9c2110 1000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文
第二十二条　擅自改变政府投资或者配置的养老设施功能和用途，由民政部门责令限期改正，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_4028abcc612777930161281fc2576142 := inBand 3000000 10000000
theorem rule_4028abcc612777930161281fc2576142 (fen : Nat) :
    fine_4028abcc612777930161281fc2576142 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161281fc2576142 2999999, fine_4028abcc612777930161281fc2576142 3000000, fine_4028abcc612777930161281fc2576142 10000000, fine_4028abcc612777930161281fc2576142 10000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文
第十条　市规划行政主管部门依法对民用建筑进行规划审查，应当就设计方案是否符合民用建筑节能强制性标准征求市建设行政主管部门的意见，市建设行政主管部门应当自收到征求意见材料之日起5日内提出意见；征求意见的时间不计算在规划许可期限内。
对不符合民用建筑节能强制性标准的，不得颁发建设工程规划许可证。
期限余量 · 「自收到征求意见材料之日起5日内」
-/
def left_4028abcc612777930161285f2b031e5f := remaining .day 5
theorem rule_4028abcc612777930161285f2b031e5f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285f2b031e5f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161285f2b031e5f .day 4, left_4028abcc612777930161285f2b031e5f .day 5, left_4028abcc612777930161285f2b031e5f .day 6, left_4028abcc612777930161285f2b031e5f .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文
第二十六条　违反本条例规定，有下列行为之一的，由城市管理行政主管部门责令限期改正，并可处五百元以上一千元以下罚款：
（一）经批准设置的户外商业、公益广告设施未按批准及登记的地点、期限、规格、设计图及效果图设置或擅自变更的；
（二）设置发布的户外商业、公益广告设施未按规定标明户外广告设置审批字号的；
（三）发布户外商业广告的间歇期内，未发布公益广告的；
（四）户外广告设施的图案、文字、灯光显示不全或者污损的；
（五）户外广告设施存在安全隐患的。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_4028abcc6127779301612864262d231a := inBand 50000 100000
theorem rule_4028abcc6127779301612864262d231a (fen : Nat) :
    fine_4028abcc6127779301612864262d231a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc6127779301612864262d231a 49999, fine_4028abcc6127779301612864262d231a 50000, fine_4028abcc6127779301612864262d231a 100000, fine_4028abcc6127779301612864262d231a 100001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文
第五十八条　公民、法人和其他组织有权举报、投诉违反本条例的行为。接受举报、投诉的机关和部门应当自接到举报、投诉之日起三十日内，依法做出处理决定，并将查处结果答复举报、投诉人；对重大违法案件，查处结果应当及时向社会公布。
期限余量 · 「自接到举报、投诉之日起三十日内」
-/
def left_2c90e5b96c128b4c016d6b9b5d492c48 := remaining .day 30
theorem rule_2c90e5b96c128b4c016d6b9b5d492c48 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016d6b9b5d492c48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96c128b4c016d6b9b5d492c48 .day 29, left_2c90e5b96c128b4c016d6b9b5d492c48 .day 30, left_2c90e5b96c128b4c016d6b9b5d492c48 .day 31, left_2c90e5b96c128b4c016d6b9b5d492c48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文
第十八条　公共停车场应当向社会公众开放。
向社会公众提供有偿服务的公共停车场，其管理者应当依法办理工商、税务登记，并在办理完毕上述登记事项之日起15日内向市城市管理委员会备案。备案时应提供下列资料：
（一）营业执照、税务登记证原件及复印件；
（二）停车场设施清单和停车场相关图则；
（三）停车场管理制度；
（四）停车场交通组织方案；
（五）法律、法规规定的其他材料。
向社会公众提供无偿服务的公共停车场，其管理者应在公共停车场投入使用之日起15日内向市城市管理委员会备案。备案时应提供停车场设施清单、停车场相关图则、停车场交通组织方案以及停车场管理制度。
上述备案事项发生变更时，应当自变更之日起10日内补充备案。
期限余量 · 「自变更之日起10日内」
-/
def left_4028abcc61277793016128034bd444f7 := remaining .day 10
theorem rule_4028abcc61277793016128034bd444f7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128034bd444f7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016128034bd444f7 .day 9, left_4028abcc61277793016128034bd444f7 .day 10, left_4028abcc61277793016128034bd444f7 .day 11, left_4028abcc61277793016128034bd444f7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文
第二十八条　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门处警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_2c90e5ba681ce0d401683cd8218609b1 := inBand 2000 20000
theorem rule_2c90e5ba681ce0d401683cd8218609b1 (fen : Nat) :
    fine_2c90e5ba681ce0d401683cd8218609b1 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_2c90e5ba681ce0d401683cd8218609b1 1999, fine_2c90e5ba681ce0d401683cd8218609b1 2000, fine_2c90e5ba681ce0d401683cd8218609b1 20000, fine_2c90e5ba681ce0d401683cd8218609b1 20001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文
第二十三条　违反本条例第九、十条规定的，由水行政主管部门予以制止，责令其清除，情节严重阻碍行洪的，处以一万元以上五万元以下罚款；造成水体污染的，提请环境保护行政主管部门依法处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127f5cdb1360d := inBand 1000000 5000000
theorem rule_4028abcc61277793016127f5cdb1360d (fen : Nat) :
    fine_4028abcc61277793016127f5cdb1360d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127f5cdb1360d 999999, fine_4028abcc61277793016127f5cdb1360d 1000000, fine_4028abcc61277793016127f5cdb1360d 5000000, fine_4028abcc61277793016127f5cdb1360d 5000001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文
第三十条　违反本条例规定，食品生产加工、餐饮服务企业、职工食堂或者列为消防安全重点单位的餐饮类个体工商户未定期对集烟罩、排油烟管道等集排油烟设施进行清洗，由消防救援机构责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
其他餐饮类个体工商户有第一款行为的，由消防救援机构责令限期改正；逾期不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181927f12760194023407661fed := inBand 200000 500000
theorem rule_ff808181927f12760194023407661fed (fen : Nat) :
    fine_ff808181927f12760194023407661fed fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181927f12760194023407661fed 199999, fine_ff808181927f12760194023407661fed 200000, fine_ff808181927f12760194023407661fed 500000, fine_ff808181927f12760194023407661fed 500001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文
第十八条　业主委员会应当自选举产生之日起三十日内，持业主大会会议决议、议事规则、管理规约等资料向社区居民委员会提交备案材料，由社区居民委员会核实资料后，上报街道办事处或者乡镇人民政府进行备案。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_4028abcc6127779301612861e0e020f4 := remaining .day 30
theorem rule_4028abcc6127779301612861e0e020f4 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612861e0e020f4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612861e0e020f4 .day 29, left_4028abcc6127779301612861e0e020f4 .day 30, left_4028abcc6127779301612861e0e020f4 .day 31, left_4028abcc6127779301612861e0e020f4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文
第十二条　非居民生活用水户因建设施工等需要临时用水的，应当向市计划节约用水管理机构申请临时用水计划。市计划节约用水管理机构应当自收到申请之日起五个工作日内予以书面答复。
临时用水户应当及时办理临时用水手续，按照规定安装符合要求的用水计量设施、缴纳水费，并指派专人管理临时用水。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_2c90e5ba6a291d8f016cd2f293274b06 := remaining .workday 5
theorem rule_2c90e5ba6a291d8f016cd2f293274b06 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016cd2f293274b06 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_2c90e5ba6a291d8f016cd2f293274b06 .workday 4, left_2c90e5ba6a291d8f016cd2f293274b06 .workday 5, left_2c90e5ba6a291d8f016cd2f293274b06 .workday 6, left_2c90e5ba6a291d8f016cd2f293274b06 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文
第二十一条　市交通运输主管部门应当制定城市轨道交通乘客守则并向社会公布。建立乘客投诉受理制度，及时受理乘客投诉，并自受理乘客投诉之日起十五个工作日内，将处理结果告知乘客。
市交通运输主管部门应当建立城市轨道交通运营服务质量考评机制，并将结果向社会公布。
期限余量 · 「自受理乘客投诉之日起十五个工作日内」
-/
def left_ff808181927f0e7b0196ce6ff69b6b8d := remaining .workday 15
theorem rule_ff808181927f0e7b0196ce6ff69b6b8d (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196ce6ff69b6b8d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181927f0e7b0196ce6ff69b6b8d .workday 14, left_ff808181927f0e7b0196ce6ff69b6b8d .workday 15, left_ff808181927f0e7b0196ce6ff69b6b8d .workday 16, left_ff808181927f0e7b0196ce6ff69b6b8d .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文
第二十一条　货运机动车违反规定载客的，由公安机关交通管理部门处以500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_4028abcc61277793016127f9444e39f6 := inBand 50000 100000
theorem rule_4028abcc61277793016127f9444e39f6 (fen : Nat) :
    fine_4028abcc61277793016127f9444e39f6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc61277793016127f9444e39f6 49999, fine_4028abcc61277793016127f9444e39f6 50000, fine_4028abcc61277793016127f9444e39f6 100000, fine_4028abcc61277793016127f9444e39f6 100001) =
    (false, true, true, false) := by decide

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文
第二十三条　邮政企业、快递企业应当向社会公布监督电话，设置监督信箱，受理用户举报或者投诉，并自接到用户举报或者投诉之日起十日内予以答复。
用户对处理结果有异议的，可以向市邮政管理机构申诉，市邮政管理机构应当自接到申诉之日起三十日内作出答复。
期限余量 · 「自接到用户举报或者投诉之日起十日内」
-/
def left_ff8080816fbc57c1016fcc5bb9d41fef := remaining .day 10
theorem rule_ff8080816fbc57c1016fcc5bb9d41fef (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fcc5bb9d41fef .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816fbc57c1016fcc5bb9d41fef .day 9, left_ff8080816fbc57c1016fcc5bb9d41fef .day 10, left_ff8080816fbc57c1016fcc5bb9d41fef .day 11, left_ff8080816fbc57c1016fcc5bb9d41fef .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文
第三十条　违反本条例规定，有下列行为之一的，由气象主管机构按照权限责令停止违法行为，处五万元以上十万元以下的罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任：
（一）无资质或者超越资质许可范围从事雷电防护装置设计、施工、检测的；
（二）在防雷装置设计、施工、检测中弄虚作假的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8080816f21a161016f285e69511161 := inBand 5000000 10000000
theorem rule_ff8080816f21a161016f285e69511161 (fen : Nat) :
    fine_ff8080816f21a161016f285e69511161 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816f21a161016f285e69511161 4999999, fine_ff8080816f21a161016f285e69511161 5000000, fine_ff8080816f21a161016f285e69511161 10000000, fine_ff8080816f21a161016f285e69511161 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
