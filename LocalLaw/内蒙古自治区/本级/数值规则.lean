import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文
第三十一条　旗县级以上人民政府管理专利工作的部门应当会同同级司法行政等部门推动建立专利纠纷调解机制，设立专业化人民调解组织。
专利权纠纷经依法设立的调解组织调解达成调解协议后，双方当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_ff8081818b288414018b50bf9bf977e4 := remaining .day 30
theorem rule_ff8081818b288414018b50bf9bf977e4 (used : Nat) :
    (∃ r : Int, left_ff8081818b288414018b50bf9bf977e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818b288414018b50bf9bf977e4 .day 29, left_ff8081818b288414018b50bf9bf977e4 .day 30, left_ff8081818b288414018b50bf9bf977e4 .day 31, left_ff8081818b288414018b50bf9bf977e4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文
第三十四条　违反本条例规定，矿山企业产能和露天剥离施工规模超过设计规模的，由乌海市及周边地区人民政府确定的监督管理部门责令改正，并处2万元以上20万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def fine_ff8081819ff54ab801a056b2e3513225 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a056b2e3513225 (fen : Nat) :
    fine_ff8081819ff54ab801a056b2e3513225 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a056b2e3513225 1999999, fine_ff8081819ff54ab801a056b2e3513225 2000000, fine_ff8081819ff54ab801a056b2e3513225 20000000, fine_ff8081819ff54ab801a056b2e3513225 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文
第三十条　人工影响天气作业单位之间转让人工影响天气作业设备的，应当自转让之日起三十日内向自治区气象主管机构备案。
期限余量 · 「自转让之日起三十日内」
-/
def left_ff80818181669aeb01816a9bd1a514b0 := remaining .day 30
theorem rule_ff80818181669aeb01816a9bd1a514b0 (used : Nat) :
    (∃ r : Int, left_ff80818181669aeb01816a9bd1a514b0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818181669aeb01816a9bd1a514b0 .day 29, left_ff80818181669aeb01816a9bd1a514b0 .day 30, left_ff80818181669aeb01816a9bd1a514b0 .day 31, left_ff80818181669aeb01816a9bd1a514b0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文
第十七条　承办单位在收到代表建议、批评和意见后，应当及时研究。对不属于本单位职权范围内的建议、批评和意见，应当在七个工作日内退回交办机构，并说明理由，由交办机构自收到退件之日起五个工作日内重新确定承办单位并交办。常务委员会代表工作委员会应当会同有关方面及时做好协调工作。
期限余量 · 「自收到退件之日起五个工作日内」
-/
def left_ff8081819ff54ab801a10f0fa0bc753f := remaining .workday 5
theorem rule_ff8081819ff54ab801a10f0fa0bc753f (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a10f0fa0bc753f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ff54ab801a10f0fa0bc753f .workday 4, left_ff8081819ff54ab801a10f0fa0bc753f .workday 5, left_ff8081819ff54ab801a10f0fa0bc753f .workday 6, left_ff8081819ff54ab801a10f0fa0bc753f .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文
第六十一条　常务委员会应当自批准地方性法规、自治条例和单行条例的决议通过之日起七日内，书面通知报请机关。对未予批准的，应当及时书面通知报请机关。
期限余量 · 「自批准地方性法规、自治条例和单行条例的决议通过之日起七日内」
-/
def left_ff8081818d736ac1018d81ae3ea46bf7 := remaining .day 7
theorem rule_ff8081818d736ac1018d81ae3ea46bf7 (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018d81ae3ea46bf7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818d736ac1018d81ae3ea46bf7 .day 6, left_ff8081818d736ac1018d81ae3ea46bf7 .day 7, left_ff8081818d736ac1018d81ae3ea46bf7 .day 8, left_ff8081818d736ac1018d81ae3ea46bf7 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文
第三十六条　工资集体合同履行过程中发生争议，经协商调解不成的，一方或者双方可以依法向当地劳动争议仲裁机构申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
期限余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def left_ff80818199e72d6e019a4c2511b77eae := remaining .day 15
theorem rule_ff80818199e72d6e019a4c2511b77eae (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a4c2511b77eae .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818199e72d6e019a4c2511b77eae .day 14, left_ff80818199e72d6e019a4c2511b77eae .day 15, left_ff80818199e72d6e019a4c2511b77eae .day 16, left_ff80818199e72d6e019a4c2511b77eae .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文
第十七条　企业职工可以对厂务公开内容进行监督评议，提出意见建议，企业相关责任人应当在三十日内给予答复或者说明，对需要整改的事项应当采取措施及时整改。
期限余量 · 「三十日内」
-/
def left_ff8081819cf9f396019dad94578a1d80 := remaining .day 30
theorem rule_ff8081819cf9f396019dad94578a1d80 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f396019dad94578a1d80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819cf9f396019dad94578a1d80 .day 29, left_ff8081819cf9f396019dad94578a1d80 .day 30, left_ff8081819cf9f396019dad94578a1d80 .day 31, left_ff8081819cf9f396019dad94578a1d80 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文
第二十二条　变更集体合同的，按照本条例规定的集体合同的签订、审查程序办理。解除集体合同的，企业应当自解除之日起七日内将有关材料报送旗县级以上人民政府人力资源社会保障行政部门，企业工会同时报送上一级工会。
期限余量 · 「自解除之日起七日内」
-/
def left_ff80818199e72d6e019a4c23dfa87e9c := remaining .day 7
theorem rule_ff80818199e72d6e019a4c23dfa87e9c (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a4c23dfa87e9c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818199e72d6e019a4c23dfa87e9c .day 6, left_ff80818199e72d6e019a4c23dfa87e9c .day 7, left_ff80818199e72d6e019a4c23dfa87e9c .day 8, left_ff80818199e72d6e019a4c23dfa87e9c .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文
第十一条　申请经营高危险性体育项目，应当符合国家规定的条件，并提交下列材料：
（一）申请书。申请书应当包括申请人的名称、住所，拟经营的高危险性体育项目，经营机构的名称、负责人姓名，经营场所地址等内容；
（二）体育设施符合相关国家标准的说明性材料；
（三）体育场所的所有权或者使用权证明；
（四）社会体育指导人员、救助人员的职业资格证明；
（五）安全保障制度和措施；
（六）营业执照；
（七）法律法规规定的其他材料。
旗县级人民政府体育行政部门应当自收到申请之日起三十日内进行实地核查，作出批准或者不予批准的决定。予以批准的，应当发给许可证；不予批准的，应当书面通知申请人并说明理由。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8081818f19d3bc018f22c33d901293 := remaining .day 30
theorem rule_ff8081818f19d3bc018f22c33d901293 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f22c33d901293 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d3bc018f22c33d901293 .day 29, left_ff8081818f19d3bc018f22c33d901293 .day 30, left_ff8081818f19d3bc018f22c33d901293 .day 31, left_ff8081818f19d3bc018f22c33d901293 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文
第四十四条　发生重大拖欠农民工工资问题的，旗县级以上人民政府对本级人民政府有关行业主管部门、经济开发园区主要负责人或者下级人民政府主要负责人进行约谈，提出限期整改要求。被约谈部门或者下级人民政府应当自约谈之日起十个工作日内整改到位并提交书面报告。
期限余量 · 「自约谈之日起十个工作日内」
-/
def left_ff808181971b83ab01978cb844a3495e := remaining .workday 10
theorem rule_ff808181971b83ab01978cb844a3495e (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01978cb844a3495e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181971b83ab01978cb844a3495e .workday 9, left_ff808181971b83ab01978cb844a3495e .workday 10, left_ff808181971b83ab01978cb844a3495e .workday 11, left_ff808181971b83ab01978cb844a3495e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文
第三十五条　违反本条例规定，擅自移动、拆除或者污损破坏标志说明、界桩等保护设施的，由元上都文化遗产管理机构处以1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_4028abcc61277793016127e3c29322ce := inBand 100000 1000000
theorem rule_4028abcc61277793016127e3c29322ce (fen : Nat) :
    fine_4028abcc61277793016127e3c29322ce fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127e3c29322ce 99999, fine_4028abcc61277793016127e3c29322ce 100000, fine_4028abcc61277793016127e3c29322ce 1000000, fine_4028abcc61277793016127e3c29322ce 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文
第三十五条　信息主体可以要求公共信用信息工作机构删除自身的表彰奖励、志愿服务、慈善捐赠等增信信息。公共信用信息工作机构应当自收到申请之日起五日内删除相关信息，并告知公共信用信息提供单位。
期限余量 · 「自收到申请之日起五日内」
-/
def left_ff8081817b63b935017b76fc4fed1e28 := remaining .day 5
theorem rule_ff8081817b63b935017b76fc4fed1e28 (used : Nat) :
    (∃ r : Int, left_ff8081817b63b935017b76fc4fed1e28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817b63b935017b76fc4fed1e28 .day 4, left_ff8081817b63b935017b76fc4fed1e28 .day 5, left_ff8081817b63b935017b76fc4fed1e28 .day 6, left_ff8081817b63b935017b76fc4fed1e28 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文
第二十六条　违反本条例第十五条规定，应当备案而未备案的，由旗县级以上公安机关责令限期改正。逾期不改正的，处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_4028abcc612777930161289264084903 := inBand 100000 500000
theorem rule_4028abcc612777930161289264084903 (fen : Nat) :
    fine_4028abcc612777930161289264084903 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161289264084903 99999, fine_4028abcc612777930161289264084903 100000, fine_4028abcc612777930161289264084903 500000, fine_4028abcc612777930161289264084903 500001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文
第四十四条　违反本条例规定，非法制造、贩卖辅警服装、标识的，由公安机关予以没收，并处违法所得三倍以上五倍以下罚款；非法购买、持有、使用辅警服装、标识的，由公安机关予以没收，并处500元以上1000元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff80818190734f1d0191360c3e382e43 := inBand 50000 100000
theorem rule_ff80818190734f1d0191360c3e382e43 (fen : Nat) :
    fine_ff80818190734f1d0191360c3e382e43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80818190734f1d0191360c3e382e43 49999, fine_ff80818190734f1d0191360c3e382e43 50000, fine_ff80818190734f1d0191360c3e382e43 100000, fine_ff80818190734f1d0191360c3e382e43 100001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文
第二十八条　公证机构及其公证员有下列行为之一的，由自治区人民政府司法行政部门或者盟行政公署、设区的市人民政府的司法行政部门对公证机构给予警告，并处2万元以上10万元以下罚款，并可以给予一个月以上三个月以下停业整顿的处罚；对公证员给予警告，并处2000元以上1万元以下罚款，并可以给予三个月以上十二个月以下停止执业的处罚；有违法所得的，没收违法所得；情节严重的，由自治区人民政府司法行政部门吊销公证员执业证书；构成犯罪的，依法追究刑事责任：
（一）严重违反规定程序进行公证；
（二）侵吞、挪用提存款物；
（三）索贿、受贿或者谋取不正当利益；
（四）出具公证书后或者作出不予办理公证、终止公证的决定后，未建立公证档案或者毁损、篡改公证档案。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_ff80818181669aeb01816b707f741d4c := inBand 200000 1000000
theorem rule_ff80818181669aeb01816b707f741d4c (fen : Nat) :
    fine_ff80818181669aeb01816b707f741d4c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818181669aeb01816b707f741d4c 199999, fine_ff80818181669aeb01816b707f741d4c 200000, fine_ff80818181669aeb01816b707f741d4c 1000000, fine_ff80818181669aeb01816b707f741d4c 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文
第五十条　违反本条例第二十六条、第二十九条规定的，由旗县级以上人民政府交通运输主管部门责令施工单位限期改正；逾期未改正的，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff808181989c86500198a1c998412f89 := inBand 5000000 10000000
theorem rule_ff808181989c86500198a1c998412f89 (fen : Nat) :
    fine_ff808181989c86500198a1c998412f89 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181989c86500198a1c998412f89 4999999, fine_ff808181989c86500198a1c998412f89 5000000, fine_ff808181989c86500198a1c998412f89 10000000, fine_ff808181989c86500198a1c998412f89 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文
第三十六条　收费公路终止收费后，收费公路经营管理者应当自终止之日起十五日内拆除收费设施。
期限余量 · 「自终止之日起十五日内」
-/
def left_ff8081819ff54ab801a10f16bb54755f := remaining .day 15
theorem rule_ff8081819ff54ab801a10f16bb54755f (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a10f16bb54755f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a10f16bb54755f .day 14, left_ff8081819ff54ab801a10f16bb54755f .day 15, left_ff8081819ff54ab801a10f16bb54755f .day 16, left_ff8081819ff54ab801a10f16bb54755f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文
第七十七条　违反本条例规定，养老机构有下列行为之一的，由旗县级以上人民政府民政部门责令改正，给予警告；情节严重的，由旗县级以上人民政府民政部门处以1万元以上3万元以下的罚款：
（一）未按照规定开展入院评估的；
（二）未与收住的老年人或者其代理人签订养老服务协议的；
（三）未按照规定的标准或者规范提供服务的；
（四）利用养老服务设施开展与养老服务宗旨无关的活动的；
（五）暂停或者终止服务，未按照规定妥善安置入住老年人的。
对有前款所列行为之一的养老机构，有关部门可以中止或者取消相关扶持、优惠措施。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def fine_ff8081817d7e729d017d9433ccb53223 := inBand 1000000 3000000
theorem rule_ff8081817d7e729d017d9433ccb53223 (fen : Nat) :
    fine_ff8081817d7e729d017d9433ccb53223 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817d7e729d017d9433ccb53223 999999, fine_ff8081817d7e729d017d9433ccb53223 1000000, fine_ff8081817d7e729d017d9433ccb53223 3000000, fine_ff8081817d7e729d017d9433ccb53223 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文
第四十三条　违反本条例第三十一条规定的，由旗县级以上人民政府农牧主管部门处2000元以上5万元以下罚款，可以责令停产停业整顿；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「2000元以上5万元以下罚款」
-/
def fine_ff808181971b83ab01978cc1059c499b := inBand 200000 5000000
theorem rule_ff808181971b83ab01978cc1059c499b (fen : Nat) :
    fine_ff808181971b83ab01978cc1059c499b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (fine_ff808181971b83ab01978cc1059c499b 199999, fine_ff808181971b83ab01978cc1059c499b 200000, fine_ff808181971b83ab01978cc1059c499b 5000000, fine_ff808181971b83ab01978cc1059c499b 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文
第四十七条　违反本条例第十四条规定，未取得农牧业机械维修技术合格证书从事农牧业机械维修活动的，由旗县级以上人民政府农牧业机械化主管部门责令限期改正；逾期不改正的，处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff8080816ecb2302016ed59216b957f7 := inBand 50000 100000
theorem rule_ff8080816ecb2302016ed59216b957f7 (fen : Nat) :
    fine_ff8080816ecb2302016ed59216b957f7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8080816ecb2302016ed59216b957f7 49999, fine_ff8080816ecb2302016ed59216b957f7 50000, fine_ff8080816ecb2302016ed59216b957f7 100000, fine_ff8080816ecb2302016ed59216b957f7 100001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文
第二十六条　违反本条例规定，农用薄膜生产者未按照规定建立农用薄膜出厂销售记录制度、销售者未按照规定建立销售台账的，由旗县级以上人民政府市场监督管理部门责令限期改正；逾期未改正的，处5000元以上5万元以下的罚款。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_ff8081819ff54ab801a10f1667e9755e := inBand 500000 5000000
theorem rule_ff8081819ff54ab801a10f1667e9755e (fen : Nat) :
    fine_ff8081819ff54ab801a10f1667e9755e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a10f1667e9755e 499999, fine_ff8081819ff54ab801a10f1667e9755e 500000, fine_ff8081819ff54ab801a10f1667e9755e 5000000, fine_ff8081819ff54ab801a10f1667e9755e 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文
第五十五条　违反本条例规定，运输用于继续饲养或者屠宰的畜禽到达目的地后，未按照规定向启运地动物卫生监督机构报告的，由旗县级以上人民政府农牧主管部门处1000元以上3000元以下罚款；情节严重的，处3000元以上3万元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def fine_ff808181844232f7018534c10c8c7f99 := inBand 100000 300000
theorem rule_ff808181844232f7018534c10c8c7f99 (fen : Nat) :
    fine_ff808181844232f7018534c10c8c7f99 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181844232f7018534c10c8c7f99 99999, fine_ff808181844232f7018534c10c8c7f99 100000, fine_ff808181844232f7018534c10c8c7f99 300000, fine_ff808181844232f7018534c10c8c7f99 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文
第二十条　劳动保障行政部门作出的重大劳动保障监察决定，应当自决定作出之日起十日内报送上一级劳动保障行政部门备案。
期限余量 · 「自决定作出之日起十日内」
-/
def left_4028abcc61277793016127c6d81807aa := remaining .day 10
theorem rule_4028abcc61277793016127c6d81807aa (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c6d81807aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127c6d81807aa .day 9, left_4028abcc61277793016127c6d81807aa .day 10, left_4028abcc61277793016127c6d81807aa .day 11, left_4028abcc61277793016127c6d81807aa .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文
第三十五条　被申请人违反人身安全保护令，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，人民法院应当给予训诫，可以根据情节轻重处以500元以上1000元以下罚款、依法予以拘留。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff80808172b5f6e30172bb159e07038e := inBand 50000 100000
theorem rule_ff80808172b5f6e30172bb159e07038e (fen : Nat) :
    fine_ff80808172b5f6e30172bb159e07038e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80808172b5f6e30172bb159e07038e 49999, fine_ff80808172b5f6e30172bb159e07038e 50000, fine_ff80808172b5f6e30172bb159e07038e 100000, fine_ff80808172b5f6e30172bb159e07038e 100001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文
第十七条　司法鉴定许可证、司法鉴定人执业证有效期五年。有效期届满需要延续的，司法鉴定机构、司法鉴定人应当在有效期届满三十日前提出延续申请。
司法鉴定登记事项发生变化的，司法鉴定机构、司法鉴定人应当自发生变化之日起三十日内提出变更申请。
延续有效期、变更登记事项按照本条例第十二条、第十三条、第十五条、第十六条规定执行。
期限余量 · 「自发生变化之日起三十日内」
-/
def left_ff808181927f1276019544cc789d02cf := remaining .day 30
theorem rule_ff808181927f1276019544cc789d02cf (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019544cc789d02cf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f1276019544cc789d02cf .day 29, left_ff808181927f1276019544cc789d02cf .day 30, left_ff808181927f1276019544cc789d02cf .day 31, left_ff808181927f1276019544cc789d02cf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文
第十六条　执法检查组应当在执法检查结束后三十日内提出执法检查报告，由主任会议决定提请常务委员会审议。
执法检查报告的内容应当包括：
（一）对所检查的法律、法规实施情况进行评价，提出执法中存在的问题和改进执法工作的建议；
（二）对有关法律、法规提出修改完善的具体建议。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127d1919e112e := remaining .day 30
theorem rule_4028abcc61277793016127d1919e112e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d1919e112e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d1919e112e .day 29, left_4028abcc61277793016127d1919e112e .day 30, left_4028abcc61277793016127d1919e112e .day 31, left_4028abcc61277793016127d1919e112e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文
第二十五条　备案审查工作机构应当对备案登记的规范性文件进行主动审查，并自备案登记之日起五个工作日内，按照职责分工，分送相关机构开展同步审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送相关机构审查。
期限余量 · 「自备案登记之日起五个工作日内」
-/
def left_ff80818190734f1d0190912c3b6302ae := remaining .workday 5
theorem rule_ff80818190734f1d0190912c3b6302ae (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0190912c3b6302ae .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818190734f1d0190912c3b6302ae .workday 4, left_ff80818190734f1d0190912c3b6302ae .workday 5, left_ff80818190734f1d0190912c3b6302ae .workday 6, left_ff80818190734f1d0190912c3b6302ae .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文
第三十条　选民名单应在选举日的二十日以前公布，对选民名单有不同意见的，可以向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定并告知申诉人。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff80818199e72d6e019a299addfc73ef := remaining .day 3
theorem rule_ff80818199e72d6e019a299addfc73ef (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a299addfc73ef .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818199e72d6e019a299addfc73ef .day 2, left_ff80818199e72d6e019a299addfc73ef .day 3, left_ff80818199e72d6e019a299addfc73ef .day 4, left_ff80818199e72d6e019a299addfc73ef .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文
第十七条　在噪声敏感建筑物集中区域，禁止在二十二时至次日六时进行产生噪声的施工作业，但抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外。
因特殊需要必须连续施工作业的，施工单位应当取得旗县级人民政府住房城乡建设主管部门或者旗县级以上人民政府指定的部门的证明，并在施工现场显著位置公示或者以其他方式公告附近居民。
旗县级人民政府住房城乡建设主管部门或者旗县级以上人民政府指定的部门对符合规定的连续施工作业申请，应当自受理之日起三个工作日内出具证明。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_ff8081819ff541ea01a056b349af3f65 := remaining .workday 3
theorem rule_ff8081819ff541ea01a056b349af3f65 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a056b349af3f65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819ff541ea01a056b349af3f65 .workday 2, left_ff8081819ff541ea01a056b349af3f65 .workday 3, left_ff8081819ff541ea01a056b349af3f65 .workday 4, left_ff8081819ff541ea01a056b349af3f65 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文
第三十五条　旗县级以上人民政府可以根据需要建立医疗废物移动处置设施和预处理设施。
医疗废物产生单位和集中处置单位应当建立完善医疗废物的分类投放、收集、贮存、交接、运输、处置体系。
医疗废物产生单位应当按照国家、自治区的规定，分类收集本单位产生的医疗废物，交由医疗废物集中处置单位处置。医疗废物集中处置单位应当及时收集、运输和处置医疗废物。不得将医疗废物混入非医疗废物中收集、贮存、运输、处置。
不具备收集医疗废物条件的基层医疗机构，旗县级人民政府可以采取政府购买服务等方式，由第三方机构收集基层医疗卫生机构的医疗废物，并在收集之日起两日内交至医疗废物集中处置单位。
不具备集中处置医疗废物条件的农村牧区，医疗卫生机构应当按照国家规定自行就地处置产生的医疗废物。
期限余量 · 「两日内」
-/
def left_ff8081819ff54ab801a056b42aba3246 := remaining .day 2
theorem rule_ff8081819ff54ab801a056b42aba3246 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a056b42aba3246 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_ff8081819ff54ab801a056b42aba3246 .day 1, left_ff8081819ff54ab801a056b42aba3246 .day 2, left_ff8081819ff54ab801a056b42aba3246 .day 3, left_ff8081819ff54ab801a056b42aba3246 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文
第二十二条　房地产价格评估机构由被征收人协商选定；自房屋征收部门公布房地产价格评估机构名单之日起十日内仍不能协商选定的，由房屋征收部门组织被征收人按照少数服从多数的原则投票确定或者采取摇号、抽签等方式随机确定。
通过投票确定或者随机确定房地产价格评估机构，备选的房地产价格评估机构不得少于三家。通过投票确定的房地产价格评估机构，应当有过半数的被征收人参加投票并获得参加投票的被征收人的过半数票。
投票确定或者随机确定房地产价格评估机构应当由公证机构现场公证。公证费用由房屋征收部门承担。
期限余量 · 「自房屋征收部门公布房地产价格评估机构名单之日起十日内」
-/
def left_4028abcc61277793016127ee9fce2e6d := remaining .day 10
theorem rule_4028abcc61277793016127ee9fce2e6d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ee9fce2e6d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127ee9fce2e6d .day 9, left_4028abcc61277793016127ee9fce2e6d .day 10, left_4028abcc61277793016127ee9fce2e6d .day 11, left_4028abcc61277793016127ee9fce2e6d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文
第四十三条　用人单位违反本条例规定，降低预备役人员在依法参加训练期间的工资、津贴和福利待遇的，由旗县级以上人民政府人力资源和社会保障部门责令限期改正；逾期不改的，处以2万元以上5万元以下罚款。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def fine_2c90e5b96c128b4c016db4a3a661326e := inBand 2000000 5000000
theorem rule_2c90e5b96c128b4c016db4a3a661326e (fen : Nat) :
    fine_2c90e5b96c128b4c016db4a3a661326e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016db4a3a661326e 1999999, fine_2c90e5b96c128b4c016db4a3a661326e 2000000, fine_2c90e5b96c128b4c016db4a3a661326e 5000000, fine_2c90e5b96c128b4c016db4a3a661326e 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文
第三十六条　违反本条例规定，矿产资源开采需要疏干排水的企业未建设地下水水位自动监测设施或者未按照要求报送监测数据的，由旗县级以上人民政府水行政主管部门处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff808181a1cf000801a21046772b33aa := inBand 2000000 10000000
theorem rule_ff808181a1cf000801a21046772b33aa (fen : Nat) :
    fine_ff808181a1cf000801a21046772b33aa fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181a1cf000801a21046772b33aa 1999999, fine_ff808181a1cf000801a21046772b33aa 2000000, fine_ff808181a1cf000801a21046772b33aa 10000000, fine_ff808181a1cf000801a21046772b33aa 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文
第十一条　地方金融组织变更下列事项，应当自变更之日起三十日内向自治区人民政府地方金融监督管理部门备案：
（一）变更名称；
（二）变更持有百分之五以上股权的股东；
（三）变更法定代表人、董事、监事、高级管理人员；
（四）增加注册资本金；
（五）在许可或者批准的经营区域内变更住所或者经营场所；
（六）其他依法应当备案的事项。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081817b52b1b0017b531d4f42022f := remaining .day 30
theorem rule_ff8081817b52b1b0017b531d4f42022f (used : Nat) :
    (∃ r : Int, left_ff8081817b52b1b0017b531d4f42022f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b52b1b0017b531d4f42022f .day 29, left_ff8081817b52b1b0017b531d4f42022f .day 30, left_ff8081817b52b1b0017b531d4f42022f .day 31, left_ff8081817b52b1b0017b531d4f42022f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文
第五十条　违反本条例第二十八条第六项规定，在运输生活垃圾过程中沿途丢弃、遗撒、滴漏生活垃圾的，由旗县级以上人民政府生活垃圾管理部门责令改正，处5万元以上50万元以下的罚款，没收违法所得。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def fine_ff8081817d7e729d017d9438a354323e := inBand 5000000 50000000
theorem rule_ff8081817d7e729d017d9438a354323e (fen : Nat) :
    fine_ff8081817d7e729d017d9438a354323e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817d7e729d017d9438a354323e 4999999, fine_ff8081817d7e729d017d9438a354323e 5000000, fine_ff8081817d7e729d017d9438a354323e 50000000, fine_ff8081817d7e729d017d9438a354323e 50000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文
第四十四条　建设工程开工前以及基础工程或者隐蔽工程施工前，建设单位或者个人应当向城市、旗县人民政府城乡规划主管部门申请验线，城市、旗县人民政府城乡规划主管部门应当在五个工作日内进行验线。经验线合格确认后，方可进行工程建设。
建设工程验线前，建设单位或者个人应当在施工现场醒目位置设置公示牌，公开建设项目规划许可内容。施工期间，应当保持公示内容的完整。
期限余量 · 「五个工作日内」
-/
def left_ff8080816eea6bee016eed9d99dc02c6 := remaining .workday 5
theorem rule_ff8080816eea6bee016eed9d99dc02c6 (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016eed9d99dc02c6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816eea6bee016eed9d99dc02c6 .workday 4, left_ff8080816eea6bee016eed9d99dc02c6 .workday 5, left_ff8080816eea6bee016eed9d99dc02c6 .workday 6, left_ff8080816eea6bee016eed9d99dc02c6 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文
第二十一条　转让房地产开发项目，转让人和受让人应当自不动产权变更登记手续办理完毕之日起三十日内，持房地产开发项目转让合同到当地住房和城乡建设主管部门备案。
期限余量 · 「自不动产权变更登记手续办理完毕之日起三十日内」
-/
def left_ff808181844230ec0185420b402a3231 := remaining .day 30
theorem rule_ff808181844230ec0185420b402a3231 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec0185420b402a3231 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844230ec0185420b402a3231 .day 29, left_ff808181844230ec0185420b402a3231 .day 30, left_ff808181844230ec0185420b402a3231 .day 31, left_ff808181844230ec0185420b402a3231 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文
第十七条　从事供热经营活动的供热单位，应当向所在地旗县级以上人民政府供热行政主管部门书面提出申请。供热行政主管部门应当自受理申请之日起二十日内作出决定。符合条件的，应当核发供热经营许可证；不符合条件的，应当书面说明理由。
供热经营许可证有效期最长不得超过五年。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff808181842c261c018534b7a0763d5d := remaining .day 20
theorem rule_ff808181842c261c018534b7a0763d5d (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018534b7a0763d5d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181842c261c018534b7a0763d5d .day 19, left_ff808181842c261c018534b7a0763d5d .day 20, left_ff808181842c261c018534b7a0763d5d .day 21, left_ff808181842c261c018534b7a0763d5d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文
第十四条　用人单位应当自用工之日起三十日内为其职工申请办理职工基本医疗保险登记并申报缴纳职工医疗保险费。
期限余量 · 「自用工之日起三十日内」
-/
def left_4028abcc61277793016127e3f2eb22f8 := remaining .day 30
theorem rule_4028abcc61277793016127e3f2eb22f8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e3f2eb22f8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e3f2eb22f8 .day 29, left_4028abcc61277793016127e3f2eb22f8 .day 30, left_4028abcc61277793016127e3f2eb22f8 .day 31, left_4028abcc61277793016127e3f2eb22f8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文
第五十条　违反本条例规定，未经许可擅自改变绿地性质和用途的，责令限期改正，并按照改变的绿地面积处每平方米300元以上3000元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「300元以上3000元以下罚款」
-/
def fine_ff8081818f19d612018f51dc9a756fe3 := inBand 30000 300000
theorem rule_ff8081818f19d612018f51dc9a756fe3 (fen : Nat) :
    fine_ff8081818f19d612018f51dc9a756fe3 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (fine_ff8081818f19d612018f51dc9a756fe3 29999, fine_ff8081818f19d612018f51dc9a756fe3 30000, fine_ff8081818f19d612018f51dc9a756fe3 300000, fine_ff8081818f19d612018f51dc9a756fe3 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文
第六十五条　生产经营单位违反本条例第三十三条、第三十四条第一款规定的，责令限期改正，可以处10万元以下的罚款；逾期未改正的，责令停产停业整顿，并处10万元以上20万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处2万元以上5万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def fine_ff808181844232f7018541f6ac170ee1 := inBand 10000000 20000000
theorem rule_ff808181844232f7018541f6ac170ee1 (fen : Nat) :
    fine_ff808181844232f7018541f6ac170ee1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff808181844232f7018541f6ac170ee1 9999999, fine_ff808181844232f7018541f6ac170ee1 10000000, fine_ff808181844232f7018541f6ac170ee1 20000000, fine_ff808181844232f7018541f6ac170ee1 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文
第十三条　宗教院校的设立、变更、合并、分设和终止，应当由全国性宗教团体向国务院宗教事务部门提出申请，或者由自治区宗教团体向自治区人民政府宗教事务部门提出申请，自治区人民政府宗教事务部门应当自收到申请之日起三十日内提出意见，报国务院宗教事务部门审批。
其他任何组织或者个人不得设立宗教院校。
期限余量 · 「自治区人民政府宗教事务部门应当自收到申请之日起三十日内」
-/
def left_ff8080816fbc57c10170cdae48016d8b := remaining .day 30
theorem rule_ff8080816fbc57c10170cdae48016d8b (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c10170cdae48016d8b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c10170cdae48016d8b .day 29, left_ff8080816fbc57c10170cdae48016d8b .day 30, left_ff8080816fbc57c10170cdae48016d8b .day 31, left_ff8080816fbc57c10170cdae48016d8b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文
第二十二条　承包方之间为方便耕种或者各自需要可以对属于同一集体经济组织的土地的土地承包经营权进行互换，并自互换合同签订之日起三十日内向发包方备案。
期限余量 · 「自互换合同签订之日起三十日内」
-/
def left_ff808181842c261c018534c10c693d8d := remaining .day 30
theorem rule_ff808181842c261c018534c10c693d8d (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018534c10c693d8d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181842c261c018534c10c693d8d .day 29, left_ff808181842c261c018534c10c693d8d .day 30, left_ff808181842c261c018534c10c693d8d .day 31, left_ff808181842c261c018534c10c693d8d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文
第三十二条　违反本办法第二十四条第一款规定，散装汽油销售经营者未对购买人身份进行查验并如实登记购买信息，或者对身份不明、拒绝身份查验的购买人进行销售的，由旗县级以上人民政府公安等部门按照职责分工责令改正；拒不改正的，处2万元以上20万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处5000元以上5万元以下罚款。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def fine_ff8081819ff54a6401a056a40e407275 := inBand 2000000 20000000
theorem rule_ff8081819ff54a6401a056a40e407275 (fen : Nat) :
    fine_ff8081819ff54a6401a056a40e407275 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a056a40e407275 1999999, fine_ff8081819ff54a6401a056a40e407275 2000000, fine_ff8081819ff54a6401a056a40e407275 20000000, fine_ff8081819ff54a6401a056a40e407275 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文
第三十六条　旗县级以上人民政府依法完成征收土地预公告、土地现状调查及结果确认、社会稳定风险评估、征地补偿安置方案公告、征地补偿登记与协议签订等征地前期工作后方可提出土地征收申请，报有批准权的人民政府批准。
征收土地申请经依法批准后，旗县级以上人民政府应当自收到征地批准文件之日起十五个工作日内，在政府门户网站和拟征收土地所在的苏木乡镇、街道和嘎查村、嘎查村民小组范围内发布土地征收公告。公告应当载明批准征地机关、批准文号、征收土地的批准用途、权属、范围、面积以及征地补偿标准、征收时间等，公告时间不得少于三十日，可以采取拍照、录像、公证等方式留存记录。对个别未达成征地补偿安置协议的，应当作出征地补偿安置决定并依法组织实施，支付征收土地补偿费用的期限自征地补偿安置决定作出之日起计算。
土地征收公告发布前，依法批准征收的土地不得动工建设。
期限余量 · 「自收到征地批准文件之日起十五个工作日内」
-/
def left_ff80818185e7f9390186009256412e09 := remaining .workday 15
theorem rule_ff80818185e7f9390186009256412e09 (used : Nat) :
    (∃ r : Int, left_ff80818185e7f9390186009256412e09 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818185e7f9390186009256412e09 .workday 14, left_ff80818185e7f9390186009256412e09 .workday 15, left_ff80818185e7f9390186009256412e09 .workday 16, left_ff80818185e7f9390186009256412e09 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文
第六十二条　妇女合法权益受到侵害的，可以向妇女联合会等妇女组织求助。妇女联合会等妇女组织应当维护被侵害妇女的合法权益，有权要求并协助有关部门或者单位查处。有关部门或者单位应当依法查处，并于三十日内予以答复；不予处理或者处理不当的，旗县级以上人民政府妇女儿童工作委员会、妇女联合会可以向其提出督促处理意见，必要时可以提请同级人民政府开展督查。
受害妇女进行诉讼需要帮助的，妇女联合会应当给予支持和帮助。
期限余量 · 「三十日内」
-/
def left_ff8081819073506301913606664b5e98 := remaining .day 30
theorem rule_ff8081819073506301913606664b5e98 (used : Nat) :
    (∃ r : Int, left_ff8081819073506301913606664b5e98 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819073506301913606664b5e98 .day 29, left_ff8081819073506301913606664b5e98 .day 30, left_ff8081819073506301913606664b5e98 .day 31, left_ff8081819073506301913606664b5e98 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文
第二十条　登记参加选举的嘎查村民名单应当在正式选举日二十日前由嘎查村民选举委员会以村民小组为单位张榜公布，并发放参选证。
对登记参加选举的嘎查村民名单有异议的，应当在名单公布之日起五日内向嘎查村民选举委员会申诉。嘎查村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
期限余量 · 「自收到申诉之日起三日内」
-/
def left_ff8081817b5e8945017b62ba69060ac7 := remaining .day 3
theorem rule_ff8081817b5e8945017b62ba69060ac7 (used : Nat) :
    (∃ r : Int, left_ff8081817b5e8945017b62ba69060ac7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817b5e8945017b62ba69060ac7 .day 2, left_ff8081817b5e8945017b62ba69060ac7 .day 3, left_ff8081817b5e8945017b62ba69060ac7 .day 4, left_ff8081817b5e8945017b62ba69060ac7 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文
第四十四条　因扑救森林火灾、防洪抢险等紧急情况需要采伐林木的，可以先进行采伐。组织抢险的单位或者部门应当在紧急情况结束之日起三十日内向当地旗县级以上人民政府林业和草原主管部门报告采伐情况。
期限余量 · 「三十日内」
-/
def left_ff8081819cf9f6cf019dad8e80f715d2 := remaining .day 30
theorem rule_ff8081819cf9f6cf019dad8e80f715d2 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019dad8e80f715d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819cf9f6cf019dad8e80f715d2 .day 29, left_ff8081819cf9f6cf019dad8e80f715d2 .day 30, left_ff8081819cf9f6cf019dad8e80f715d2 .day 31, left_ff8081819cf9f6cf019dad8e80f715d2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文
第二十六条　当事人对鉴定结论有异议的，可以自接到鉴定结论之日起十五日内，向上一级母婴保健医学技术鉴定委员会申请重新鉴定。上一级母婴保健医学技术鉴定委员会应当自收到鉴定申请书之日起三十日内作出鉴定结论，并将书面鉴定结论送达当事人，特殊情况不得超过九十日。
自治区母婴保健医学技术鉴定委员会的鉴定为终级鉴定。
期限余量 · 「自接到鉴定结论之日起十五日内」
-/
def left_ff80818181668bed01816b7922ae1ff8 := remaining .day 15
theorem rule_ff80818181668bed01816b7922ae1ff8 (used : Nat) :
    (∃ r : Int, left_ff80818181668bed01816b7922ae1ff8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818181668bed01816b7922ae1ff8 .day 14, left_ff80818181668bed01816b7922ae1ff8 .day 15, left_ff80818181668bed01816b7922ae1ff8 .day 16, left_ff80818181668bed01816b7922ae1ff8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文
第四十五条　经营者对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，应当按照规定或者约定履行义务，不得故意拖延或者无理拒绝。
前款所称的故意拖延或者无理拒绝是指：
（一）经营者自接到消费者、行政管理部门、消费者权益保护委员会向其提出履行义务要求的通知之日起十个工作日内不作答复的；
（二）经营者在承诺履行义务后三日内或者在与消费者达成协议约定的履行期限后三日内仍不实际履行承诺义务的；
（三）不履行行政管理部门作出的决定或者消费者权益保护委员会作出的调解协议的。
期限余量 · 「自接到消费者、行政管理部门、消费者权益保护委员会向其提出履行义务要求的通知之日起十个工作日内」
-/
def left_ff80818181668bed01816b85ef202050 := remaining .workday 10
theorem rule_ff80818181668bed01816b85ef202050 (used : Nat) :
    (∃ r : Int, left_ff80818181668bed01816b85ef202050 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818181668bed01816b85ef202050 .workday 9, left_ff80818181668bed01816b85ef202050 .workday 10, left_ff80818181668bed01816b85ef202050 .workday 11, left_ff80818181668bed01816b85ef202050 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文
第十九条　违反本办法规定，单位或者个人雇用他人冒名顶替献血的，由旗县级以上人民政府卫生健康主管部门处1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff8081819aedd63e019b48bd9422668a := inBand 100000 1000000
theorem rule_ff8081819aedd63e019b48bd9422668a (fen : Nat) :
    fine_ff8081819aedd63e019b48bd9422668a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819aedd63e019b48bd9422668a 99999, fine_ff8081819aedd63e019b48bd9422668a 100000, fine_ff8081819aedd63e019b48bd9422668a 1000000, fine_ff8081819aedd63e019b48bd9422668a 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文
第二十四条　医疗机构配制的制剂需要在其他医疗机构调剂使用的，配制制剂的医疗机构或者需要制剂的医疗机构应当向自治区人民政府药品监督管理部门提出申请。自治区人民政府药品监督管理部门应当自收到申请之日起15日内作出是否批准的决定。
蒙药制剂经自治区人民政府药品监督管理部门批准，可以在特定区域调剂使用。具体办法由自治区人民政府药品监督管理部门会同卫生行政管理部门制定。
期限余量 · 「自治区人民政府药品监督管理部门应当自收到申请之日起15日内」
-/
def left_ff8081817b63b679017b7b5cb3e937c0 := remaining .day 15
theorem rule_ff8081817b63b679017b7b5cb3e937c0 (used : Nat) :
    (∃ r : Int, left_ff8081817b63b679017b7b5cb3e937c0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817b63b679017b7b5cb3e937c0 .day 14, left_ff8081817b63b679017b7b5cb3e937c0 .day 15, left_ff8081817b63b679017b7b5cb3e937c0 .day 16, left_ff8081817b63b679017b7b5cb3e937c0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文
第十九条　行政复议机构应当自收到回避申请之日起三日内以书面形式作出是否回避的决定。被申请回避的人员和主动申请回避的人员在行政复议机构作出是否回避的决定前，应当暂停参与本案的工作，但案件需要采取紧急措施的除外。
期限余量 · 「自收到回避申请之日起三日内」
-/
def left_ff8081819073506301909123cdf572f4 := remaining .day 3
theorem rule_ff8081819073506301909123cdf572f4 (used : Nat) :
    (∃ r : Int, left_ff8081819073506301909123cdf572f4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819073506301909123cdf572f4 .day 2, left_ff8081819073506301909123cdf572f4 .day 3, left_ff8081819073506301909123cdf572f4 .day 4, left_ff8081819073506301909123cdf572f4 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文
第十条　机动车加装压缩天然气或者液化天然气燃料装置的，机动车所有人应当在加装后10日内向车辆管理所申请变更登记。
申请变更登记的，机动车所有人应当填写申请表，交验机动车，并提交机动车所有人身份证明、机动车登记证书、机动车行驶证以及由具有资质的改装厂和特种设备检验检测机构出具的压缩天然气或者液化天然气燃料装置改装、检验合格证明。
车辆管理部门应当自受理之日起1日内，确认机动车，审查提交的证明、凭证，在机动车登记证书、行驶证上签注变更事项。
期限余量 · 「自受理之日起1日内」
-/
def left_ff8080816ecb2302016ed558eed7561e := remaining .day 1
theorem rule_ff8080816ecb2302016ed558eed7561e (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed558eed7561e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (left_ff8080816ecb2302016ed558eed7561e .day 0, left_ff8080816ecb2302016ed558eed7561e .day 1, left_ff8080816ecb2302016ed558eed7561e .day 2, left_ff8080816ecb2302016ed558eed7561e .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文
第十四条　申请举行集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定书之日起三日内，向同级人民政府书面申请复议，并附主管机关作出的不许可决定书。人民政府应当自接到申请复议书之日起三日内作出决定，并通知集会、游行、示威负责人和主管机关。
期限余量 · 「自接到决定书之日起三日内」
-/
def left_4028abcc61277793016127d90a6017ee := remaining .day 3
theorem rule_4028abcc61277793016127d90a6017ee (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d90a6017ee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127d90a6017ee .day 2, left_4028abcc61277793016127d90a6017ee .day 3, left_4028abcc61277793016127d90a6017ee .day 4, left_4028abcc61277793016127d90a6017ee .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文
第二十四条　旗县级以上人民政府人力资源社会保障等相关部门收到《工会劳动法律监督建议书》后，对有明确违法行为人和违法事实且属于本行政主管部门管辖的，应当在五个工作日内立案。自立案之日起九十日内完成调查处理。
旗县级以上人民政府人力资源社会保障等相关部门应当在结案后五个工作日内将调查情况和处理结果书面告知同级工会。
期限余量 · 「自立案之日起九十日内」
-/
def left_ff80818199e72aa4019a4c254fea065a := remaining .day 90
theorem rule_ff80818199e72aa4019a4c254fea065a (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a4c254fea065a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80818199e72aa4019a4c254fea065a .day 89, left_ff80818199e72aa4019a4c254fea065a .day 90, left_ff80818199e72aa4019a4c254fea065a .day 91, left_ff80818199e72aa4019a4c254fea065a .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文
第二十五条　违反本条例规定，擅自移动、涂改、损毁引绰济辽工程保护标志、标识标牌的，由旗县级以上人民政府水行政主管部门责令限期改正；逾期不改正的，处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff808181989c88400198a1957aee30cb := inBand 50000 200000
theorem rule_ff808181989c88400198a1957aee30cb (fen : Nat) :
    fine_ff808181989c88400198a1957aee30cb fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181989c88400198a1957aee30cb 49999, fine_ff808181989c88400198a1957aee30cb 50000, fine_ff808181989c88400198a1957aee30cb 200000, fine_ff808181989c88400198a1957aee30cb 200001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文
第三十五条　有服兵役义务的公民拒绝、逃避兵役登记的，由旗县级人民政府责令限期改正；逾期不改正的，由旗县级人民政府强制其履行兵役义务，并处以1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff8081819e48b493019ed8bfd7e921a1 := inBand 100000 1000000
theorem rule_ff8081819e48b493019ed8bfd7e921a1 (fen : Nat) :
    fine_ff8081819e48b493019ed8bfd7e921a1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819e48b493019ed8bfd7e921a1 99999, fine_ff8081819e48b493019ed8bfd7e921a1 100000, fine_ff8081819e48b493019ed8bfd7e921a1 1000000, fine_ff8081819e48b493019ed8bfd7e921a1 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文
第四十九条　违反本条例规定，在城市建成区的景观河道、湖泊内游泳、捕鱼的，由城市管理综合执法部门责令改正；拒不改正的，处50元以上500元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def fine_ff8081817b52b1b0017b5333936d02e5 := inBand 5000 50000
theorem rule_ff8081817b52b1b0017b5333936d02e5 (fen : Nat) :
    fine_ff8081817b52b1b0017b5333936d02e5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8081817b52b1b0017b5333936d02e5 4999, fine_ff8081817b52b1b0017b5333936d02e5 5000, fine_ff8081817b52b1b0017b5333936d02e5 50000, fine_ff8081817b52b1b0017b5333936d02e5 50001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文
第六十三条　旗县级以上人民政府旅游主管部门应当在主要交通枢纽、旅游景区、宾馆酒店、购物场所等公共场所公布投诉方式。
旗县级以上人民政府旅游主管部门接到旅游者投诉后，应当在五日内进行审查。符合受理条件的，应当自接到投诉之日起十五日内作出处理决定；情况复杂的，经本部门负责人批准可以延长处理时间，处理时间最长不得超过三十日；不符合受理条件的，应当告知不予受理的理由；需要移交有关部门的，应当及时移交并告知投诉者。
期限余量 · 「自接到投诉之日起十五日内」
-/
def left_4028abcc6127779301612892076548a6 := remaining .day 15
theorem rule_4028abcc6127779301612892076548a6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612892076548a6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612892076548a6 .day 14, left_4028abcc6127779301612892076548a6 .day 15, left_4028abcc6127779301612892076548a6 .day 16, left_4028abcc6127779301612892076548a6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文
第三十五条　违反本条例规定，擅自拆除无线电监测设施的，由无线电管理机构责令改正，拒不改正的，处1万元以上3万元以下罚款；造成损害的，侵害人依法承担赔偿责任。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff80818182d3c73b0182d7dc7e6909e5 := inBand 1000000 3000000
theorem rule_ff80818182d3c73b0182d7dc7e6909e5 (fen : Nat) :
    fine_ff80818182d3c73b0182d7dc7e6909e5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818182d3c73b0182d7dc7e6909e5 999999, fine_ff80818182d3c73b0182d7dc7e6909e5 1000000, fine_ff80818182d3c73b0182d7dc7e6909e5 3000000, fine_ff80818182d3c73b0182d7dc7e6909e5 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文
第二十五条　违反本条例规定，擅自在林木种质资源库、种质资源保护区或者保护地进行有害于种质资源试验的，由旗县级以上人民政府林业和草原主管部门责令停止，对直接责任人员处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def fine_ff8081817d7e729d017d943d0cc63258 := inBand 500000 3000000
theorem rule_ff8081817d7e729d017d943d0cc63258 (fen : Nat) :
    fine_ff8081817d7e729d017d943d0cc63258 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081817d7e729d017d943d0cc63258 499999, fine_ff8081817d7e729d017d943d0cc63258 500000, fine_ff8081817d7e729d017d943d0cc63258 3000000, fine_ff8081817d7e729d017d943d0cc63258 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文
第十一条　假冒伪劣商品被查获后，受送达人下落不明的，市场监督管理部门应当公告通知当事人。当事人自公告之日起三十日内未到市场监督管理部门接受处理的，市场监督管理部门可以对涉案物品依照有关规定处理，并依法追究当事人的法律责任。
期限余量 · 「自公告之日起三十日内」
-/
def left_ff80818181668bed01816b8188712034 := remaining .day 30
theorem rule_ff80818181668bed01816b8188712034 (used : Nat) :
    (∃ r : Int, left_ff80818181668bed01816b8188712034 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818181668bed01816b8188712034 .day 29, left_ff80818181668bed01816b8188712034 .day 30, left_ff80818181668bed01816b8188712034 .day 31, left_ff80818181668bed01816b8188712034 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文
第十八条　地方标准发布后六十日内由自治区人民政府标准化行政主管部门向国务院标准化行政主管部门备案。备案材料应当包括发布公告及地方标准文本。
盟行政公署、设区的市人民政府标准化行政主管部门组织制定的地方标准，应当自发布之日起二十日内向自治区人民政府标准化行政主管部门报送备案材料。
期限余量 · 「自发布之日起二十日内」
-/
def left_ff808181806a99b401806fb5d1003f28 := remaining .day 20
theorem rule_ff808181806a99b401806fb5d1003f28 (used : Nat) :
    (∃ r : Int, left_ff808181806a99b401806fb5d1003f28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181806a99b401806fb5d1003f28 .day 19, left_ff808181806a99b401806fb5d1003f28 .day 20, left_ff808181806a99b401806fb5d1003f28 .day 21, left_ff808181806a99b401806fb5d1003f28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文
第三十四条　单位和个人持有效的身份证件等合法证明，可以利用已经开放的档案。
档案馆不按照规定开放利用的，单位和个人可以向同级档案主管部门投诉，接到投诉的档案主管部门应当及时调查处理，自接到投诉之日起三十日内将处理结果告知投诉人。
利用档案涉及知识产权、个人信息的，应当遵守有关法律、行政法规的规定。
期限余量 · 「自接到投诉之日起三十日内」
-/
def left_ff808181844230ec018541f2142c31de := remaining .day 30
theorem rule_ff808181844230ec018541f2142c31de (used : Nat) :
    (∃ r : Int, left_ff808181844230ec018541f2142c31de .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844230ec018541f2142c31de .day 29, left_ff808181844230ec018541f2142c31de .day 30, left_ff808181844230ec018541f2142c31de .day 31, left_ff808181844230ec018541f2142c31de .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文
第五十七条　违反本条例第二十七条规定，铁路、公路、电力、石油、燃气、化工管道的管理单位和工矿企业在野外施工作业，未在易引发火灾的地段和地带设置防火隔离带和防火警示标志的，由旗县级以上森林公安机关责令改正，给予警告，对个人并处200元以上2000元以下罚款，对单位并处2000元以上5000元以下罚款。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def fine_4028abcc61277793016127e5dabd24f7 := inBand 200000 500000
theorem rule_4028abcc61277793016127e5dabd24f7 (fen : Nat) :
    fine_4028abcc61277793016127e5dabd24f7 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc61277793016127e5dabd24f7 199999, fine_4028abcc61277793016127e5dabd24f7 200000, fine_4028abcc61277793016127e5dabd24f7 500000, fine_4028abcc61277793016127e5dabd24f7 500001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文
第十七条　旗县级以上人民政府城乡规划行政主管部门依法对民用建筑进行规划审查，应当就设计方案是否符合民用建筑节能强制性标准或者绿色建筑标准，征求同级住房和城乡建设行政主管部门意见；住房和城乡建设行政主管部门自收到征求意见材料之日起10日内提出意见。
对不符合民用建筑节能强制性标准或者绿色建筑标准的，不得颁发建设工程规划许可证。
期限余量 · 「自收到征求意见材料之日起10日内」
-/
def left_2c90e5ba6a291d8f016cbd47529d442c := remaining .day 10
theorem rule_2c90e5ba6a291d8f016cbd47529d442c (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016cbd47529d442c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5ba6a291d8f016cbd47529d442c .day 9, left_2c90e5ba6a291d8f016cbd47529d442c .day 10, left_2c90e5ba6a291d8f016cbd47529d442c .day 11, left_2c90e5ba6a291d8f016cbd47529d442c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文
第三十二条　违反本条例规定，使用不符合技术要求的气象专用技术装备、气象计量器具，造成危害的，由旗县级以上气象主管机构责令改正，给予警告，可以并处5000元以上5万元以下的罚款。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_ff8081818f19d70e018f22bd989f0eb7 := inBand 500000 5000000
theorem rule_ff8081818f19d70e018f22bd989f0eb7 (fen : Nat) :
    fine_ff8081818f19d70e018f22bd989f0eb7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818f19d70e018f22bd989f0eb7 499999, fine_ff8081818f19d70e018f22bd989f0eb7 500000, fine_ff8081818f19d70e018f22bd989f0eb7 5000000, fine_ff8081818f19d70e018f22bd989f0eb7 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文
第三十三条　违反本条例第十四条规定，光伏发电站、风力发电设施布设在具有防洪、供水功能和水生态、水环境保护需求区域的，由旗县级以上人民政府水行政主管部门责令停止违法行为，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff808181844230ec01853f4ef75e2f89 := inBand 1000000 10000000
theorem rule_ff808181844230ec01853f4ef75e2f89 (fen : Nat) :
    fine_ff808181844230ec01853f4ef75e2f89 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181844230ec01853f4ef75e2f89 999999, fine_ff808181844230ec01853f4ef75e2f89 1000000, fine_ff808181844230ec01853f4ef75e2f89 10000000, fine_ff808181844230ec01853f4ef75e2f89 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文
第四十九条　违反本条例第三十一条规定，未经批准擅自复制、转让或者转借测绘成果的，由测绘行政主管部门给予警告，并可处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_ff8081817b5e8b6b017b62c7c4660b65 := inBand 1000000 5000000
theorem rule_ff8081817b5e8b6b017b62c7c4660b65 (fen : Nat) :
    fine_ff8081817b5e8b6b017b62c7c4660b65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817b5e8b6b017b62c7c4660b65 999999, fine_ff8081817b5e8b6b017b62c7c4660b65 1000000, fine_ff8081817b5e8b6b017b62c7c4660b65 5000000, fine_ff8081817b5e8b6b017b62c7c4660b65 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文
第六十三条　违反本条例规定，公共娱乐场所使用明火照明、燃放烟花爆竹的，责令停止违法行为，处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_ff808181844232f7018534bc611a7f79 := inBand 500000 5000000
theorem rule_ff808181844232f7018534bc611a7f79 (fen : Nat) :
    fine_ff808181844232f7018534bc611a7f79 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181844232f7018534bc611a7f79 499999, fine_ff808181844232f7018534bc611a7f79 500000, fine_ff808181844232f7018534bc611a7f79 5000000, fine_ff808181844232f7018534bc611a7f79 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文
第四十七条　违反本条例规定，建设项目擅自占用自治区级重要湿地的，由旗县级以上人民政府林业草原等有关部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米500元以上2000元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff808181a0bc9b0a01a10f148d217110 := inBand 50000 200000
theorem rule_ff808181a0bc9b0a01a10f148d217110 (fen : Nat) :
    fine_ff808181a0bc9b0a01a10f148d217110 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a10f148d217110 49999, fine_ff808181a0bc9b0a01a10f148d217110 50000, fine_ff808181a0bc9b0a01a10f148d217110 200000, fine_ff808181a0bc9b0a01a10f148d217110 200001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文
第四十八条　违反本条例规定，煤矿企业未建立安全生产责任制监督考核和激励机制的，由旗县级以上人民政府煤炭管理部门责令限期改正，处5万元以上10万元以下的罚款；逾期未改正的，责令停产停业，并处10万元以上20万元以下的罚款，对直接负责的主管人员和其他直接责任人员处2万元以上5万元以下的罚款。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def fine_ff808181844232f701853f4b380f0c71 := inBand 10000000 20000000
theorem rule_ff808181844232f701853f4b380f0c71 (fen : Nat) :
    fine_ff808181844232f701853f4b380f0c71 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff808181844232f701853f4b380f0c71 9999999, fine_ff808181844232f701853f4b380f0c71 10000000, fine_ff808181844232f701853f4b380f0c71 20000000, fine_ff808181844232f701853f4b380f0c71 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文
第三十三条　燃气用户有权就燃气经营的收费、服务向燃气经营者查询，可以向有关部门或者组织投诉。燃气经营者应当自收到查询之日起三日内予以答复;有关部门和组织应当自收到投诉之日起十五日内予以处理。对不符合法律、法规规定的燃气服务费，燃气用户有权拒缴。
期限余量 · 「自收到查询之日起三日内」
-/
def left_ff808181806a84f101806fc9765744a6 := remaining .day 3
theorem rule_ff808181806a84f101806fc9765744a6 (used : Nat) :
    (∃ r : Int, left_ff808181806a84f101806fc9765744a6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181806a84f101806fc9765744a6 .day 2, left_ff808181806a84f101806fc9765744a6 .day 3, left_ff808181806a84f101806fc9765744a6 .day 4, left_ff808181806a84f101806fc9765744a6 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文
第二十条　筹备组应当自组成之日起六十日内首次召开业主大会会议，并通过管理规约、业主大会议事规则，选举产生业主委员会。
业主委员会成立后筹备组自行解散。
期限余量 · 「自组成之日起六十日内」
-/
def left_ff8081818fe2c823018ff0af8b9a38be := remaining .day 60
theorem rule_ff8081818fe2c823018ff0af8b9a38be (used : Nat) :
    (∃ r : Int, left_ff8081818fe2c823018ff0af8b9a38be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818fe2c823018ff0af8b9a38be .day 59, left_ff8081818fe2c823018ff0af8b9a38be .day 60, left_ff8081818fe2c823018ff0af8b9a38be .day 61, left_ff8081818fe2c823018ff0af8b9a38be .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文
第三十九条　特种设备的受检单位对检验检测的数据或者结论有异议的，可以自收到检验报告之日起十五日内向所在地盟行政公署、设区的市人民政府特种设备安全监督管理部门申请复检。受理复检申请的特种设备安全监督管理部门应当在十五日内委托其他特种设备检验检测机构进行复检。
复检所需费用，由提出异议的单位先行支付；原检验检测数据或者结论错误的，复检费用由原特种设备检验检测机构承担。
期限余量 · 「自收到检验报告之日起十五日内」
-/
def left_ff80818181669aeb01816b7e242c1db7 := remaining .day 15
theorem rule_ff80818181669aeb01816b7e242c1db7 (used : Nat) :
    (∃ r : Int, left_ff80818181669aeb01816b7e242c1db7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818181669aeb01816b7e242c1db7 .day 14, left_ff80818181669aeb01816b7e242c1db7 .day 15, left_ff80818181669aeb01816b7e242c1db7 .day 16, left_ff80818181669aeb01816b7e242c1db7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文
第三十八条　违反本条例第十四条第二款规定，电信设施建设单位拒不执行电信设施共建共享规定的，由自治区电信管理机构责令限期改正；逾期未改正的，处以1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_4028abcc612777930161282c42ef6f5c := inBand 1000000 5000000
theorem rule_4028abcc612777930161282c42ef6f5c (fen : Nat) :
    fine_4028abcc612777930161282c42ef6f5c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282c42ef6f5c 999999, fine_4028abcc612777930161282c42ef6f5c 1000000, fine_4028abcc612777930161282c42ef6f5c 5000000, fine_4028abcc612777930161282c42ef6f5c 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文
第二十八条　有下列情形之一的，电力设施所有人可以先行对树木采取修剪、砍伐或者其他处理措施，事后十五日内书面通知树木所有者，并将砍伐树木的情况报当地旗县级以上林业和草原主管部门：
（一）生产作业、交通事故等外力因素致使树木倾斜或者倒伏，危及电力设施安全的；
（二）因不可抗力造成树木危及电力设施安全的；
（三）处置电力设施突发事件，需要采取相应应急措施的；
（四）其他严重危害电力设施安全的情形。
涉及古树名木的，应当按照法律、法规的有关规定执行。
期限余量 · 「十五日内」
-/
def left_ff808181844230ec0185420aa4713230 := remaining .day 15
theorem rule_ff808181844230ec0185420aa4713230 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec0185420aa4713230 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181844230ec0185420aa4713230 .day 14, left_ff808181844230ec0185420aa4713230 .day 15, left_ff808181844230ec0185420aa4713230 .day 16, left_ff808181844230ec0185420aa4713230 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文
第十五条　电动自行车所有人应当自购车之日起三十日内，通过网上申请登记或者到盟行政公署、设区的市人民政府公安机关交通管理部门、旗县级人民政府公安机关交通管理部门、电动自行车登记代办服务点申请登记。
期限余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def left_ff808181971b897301978cbbbb023da2 := remaining .day 30
theorem rule_ff808181971b897301978cbbbb023da2 (used : Nat) :
    (∃ r : Int, left_ff808181971b897301978cbbbb023da2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b897301978cbbbb023da2 .day 29, left_ff808181971b897301978cbbbb023da2 .day 30, left_ff808181971b897301978cbbbb023da2 .day 31, left_ff808181971b897301978cbbbb023da2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文
第四十五条　违反本条例规定，为未经定点违法从事畜禽屠宰活动的单位和个人提供畜禽屠宰场所或者畜禽产品储存设施，或者为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所的，由旗县级以上人民政府农牧主管部门责令改正，没收违法所得，并处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff80818199e72d6e019a280ace0062f4 := inBand 5000000 10000000
theorem rule_ff80818199e72d6e019a280ace0062f4 (fen : Nat) :
    fine_ff80818199e72d6e019a280ace0062f4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80818199e72d6e019a280ace0062f4 4999999, fine_ff80818199e72d6e019a280ace0062f4 5000000, fine_ff80818199e72d6e019a280ace0062f4 10000000, fine_ff80818199e72d6e019a280ace0062f4 10000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文
第二十三条　申请勘查许可证、采矿许可证的，应当向原矿业权出让部门提交申请书、矿业权证书，以及相应的勘查方案或者开采方案等材料。原矿业权出让部门应当自受理申请之日起15个工作日内作出是否批准的决定。予以批准的，核发勘查许可证、采矿许可证；不予批准的，书面通知申请人并说明理由。
原矿业权出让部门受理申请后，可以组织专家对勘查方案、开采方案进行评审，并在10个工作日内出具评审意见。评审所需时间不计算在许可审查期限内，费用不得由矿业权人承担。
勘查许可证、采矿许可证期限届满日期与探矿权、采矿权期限届满日期一致。
原矿业权出让部门核发采矿许可证后，应当及时通知开采区域有关人民政府组织落实采矿权勘界工作。
期限余量 · 「自受理申请之日起15个工作日内」
-/
def left_ff8081819ff54a6401a056ab40ae7338 := remaining .workday 15
theorem rule_ff8081819ff54a6401a056ab40ae7338 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a056ab40ae7338 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819ff54a6401a056ab40ae7338 .workday 14, left_ff8081819ff54a6401a056ab40ae7338 .workday 15, left_ff8081819ff54a6401a056ab40ae7338 .workday 16, left_ff8081819ff54a6401a056ab40ae7338 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文
第四十八条　违反本条例第四十五条规定，信用服务机构及其从业人员有下列行为之一的，由旗县级以上人民政府发展改革部门没收违法所得，对单位处2万元以上20万元以下罚款，对个人处1万元以上5万元以下罚款；对信用主体合法权益造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任：
（一）通过虚假宣传、承诺评价等级等方式承揽业务的；
（二）对信用主体进行恶意评级的；
（三）出具虚假信用评价报告的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff80818190734f1d019135ff4e892da4 := inBand 1000000 5000000
theorem rule_ff80818190734f1d019135ff4e892da4 (fen : Nat) :
    fine_ff80818190734f1d019135ff4e892da4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818190734f1d019135ff4e892da4 999999, fine_ff80818190734f1d019135ff4e892da4 1000000, fine_ff80818190734f1d019135ff4e892da4 5000000, fine_ff80818190734f1d019135ff4e892da4 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文
第四十四条　对依法可以提前解除强制隔离戒毒或者延长强制隔离戒毒期限的，由强制隔离戒毒场所提出意见，报强制隔离戒毒决定机关批准。强制隔离戒毒决定机关应当自收到意见之日起七日内，作出是否批准的决定。
对批准提前解除强制隔离戒毒或者延长强制隔离戒毒期限的，强制隔离戒毒决定机关应当出具提前解除强制隔离戒毒决定书或者延长强制隔离戒毒期限决定书，送达被决定人，并在送达后二十四小时以内通知被决定人的家属、所在单位以及户籍所在地或者现居住地公安派出所；对不予批准提前解除强制隔离戒毒或者延长强制隔离戒毒期限的，强制隔离戒毒决定机关应当书面说明理由，告知强制隔离戒毒场所。
强制隔离戒毒决定机关的上级公安机关应当对提前解除强制隔离戒毒或者延长强制隔离戒毒期限工作进行监督指导。
期限余量 · 「自收到意见之日起七日内」
-/
def left_ff80818182d3f5810182d7d3752b0898 := remaining .day 7
theorem rule_ff80818182d3f5810182d7d3752b0898 (used : Nat) :
    (∃ r : Int, left_ff80818182d3f5810182d7d3752b0898 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818182d3f5810182d7d3752b0898 .day 6, left_ff80818182d3f5810182d7d3752b0898 .day 7, left_ff80818182d3f5810182d7d3752b0898 .day 8, left_ff80818182d3f5810182d7d3752b0898 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文
第三十七条　捐赠人有权查询、复制其捐赠财产管理、使用的有关资料；旗县级以上红十字会应当在接到捐赠人要求之日起二十个工作日内如实提供有关资料。
旗县级以上红十字会违反募捐方案、捐赠人意愿或者捐赠协议约定的用途，滥用捐赠财产的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向人民政府民政部门投诉、举报或者向人民法院提起诉讼。
期限余量 · 「二十个工作日内」
-/
def left_ff80808172b5f24f01732c5e34ea376c := remaining .workday 20
theorem rule_ff80808172b5f24f01732c5e34ea376c (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f01732c5e34ea376c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808172b5f24f01732c5e34ea376c .workday 19, left_ff80808172b5f24f01732c5e34ea376c .workday 20, left_ff80808172b5f24f01732c5e34ea376c .workday 21, left_ff80808172b5f24f01732c5e34ea376c .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文
第二十二条　自治区建立统计登记制度。
自治区行政区域内的国家机关、社会团体、企业事业组织、其他社会组织、承包经营户和个体工商户，自批准成立或者领取营业执照之日起30日内，必须向人民政府统计机构办理统计登记。
统计登记办法由自治区人民政府制定。
期限余量 · 「自批准成立或者领取营业执照之日起30日内」
-/
def left_4028abcc612777930161285479ae13f6 := remaining .day 30
theorem rule_4028abcc612777930161285479ae13f6 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285479ae13f6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285479ae13f6 .day 29, left_4028abcc612777930161285479ae13f6 .day 30, left_4028abcc612777930161285479ae13f6 .day 31, left_4028abcc612777930161285479ae13f6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文
第四十五条　违反本条例规定，洗浴、洗车等经营场所未安装节水设施的，由旗县级以上人民政府水行政主管部门责令限期改正，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_ff808181989c86500198a1c210322f29 := inBand 500000 2000000
theorem rule_ff808181989c86500198a1c210322f29 (fen : Nat) :
    fine_ff808181989c86500198a1c210322f29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181989c86500198a1c210322f29 499999, fine_ff808181989c86500198a1c210322f29 500000, fine_ff808181989c86500198a1c210322f29 2000000, fine_ff808181989c86500198a1c210322f29 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文
第二十四条　草原使用者、草原承包经营者对旗县级人民政府核定的具体适宜载畜量有异议的，可以自公布之日起三十日内向旗县级人民政府申请复核。旗县级人民政府应当在收到复核申请之日起十五日内作出复核决定。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181971b897301978cc2bbc63df4 := remaining .day 30
theorem rule_ff808181971b897301978cc2bbc63df4 (used : Nat) :
    (∃ r : Int, left_ff808181971b897301978cc2bbc63df4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b897301978cc2bbc63df4 .day 29, left_ff808181971b897301978cc2bbc63df4 .day 30, left_ff808181971b897301978cc2bbc63df4 .day 31, left_ff808181971b897301978cc2bbc63df4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文
第三十五条　行政执法部门对行政执法监督处理决定不服的，可以在收到处理决定之日起三十日内向作出处理决定的行政执法监督机构申请复查。
作出处理决定的行政执法监督机构应当在收到复查申请之日起十日内作出复查决定。
期限余量 · 「三十日内」
-/
def left_ff8081817b63b935017b7b4861897b93 := remaining .day 30
theorem rule_ff8081817b63b935017b7b4861897b93 (used : Nat) :
    (∃ r : Int, left_ff8081817b63b935017b7b4861897b93 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b63b935017b7b4861897b93 .day 29, left_ff8081817b63b935017b7b4861897b93 .day 30, left_ff8081817b63b935017b7b4861897b93 .day 31, left_ff8081817b63b935017b7b4861897b93 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文
第十九条　法定和授权的计量检定机构接到受检计量器具时，应当在20日内完成检定、校准、测试工作，因特殊情况需要延长时间的，由计量检定机构与送检方协商确定。
处理因计量数据引起的纠纷，以法定、授权的计量检定机构或者依法成立的计量公正服务机构出具的检测数据为准。
期限余量 · 「20日内」
-/
def left_ff8081817d7e735a017d94439bb4454a := remaining .day 20
theorem rule_ff8081817d7e735a017d94439bb4454a (used : Nat) :
    (∃ r : Int, left_ff8081817d7e735a017d94439bb4454a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817d7e735a017d94439bb4454a .day 19, left_ff8081817d7e735a017d94439bb4454a .day 20, left_ff8081817d7e735a017d94439bb4454a .day 21, left_ff8081817d7e735a017d94439bb4454a .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文
第三十五条　违反本条例规定，有下列行为之一的，由公安机关、边境管理部门、出入境边防检查机关按照职责权限处警告或者500元以下罚款；情节严重的，处500元以上3000元以下罚款；构成犯罪的，依法追究刑事责任：
（一）进出边境管理区拒绝接受边境管理部门检查；
（二）擅自攀爬、翻（穿）越铁丝网、铁栅栏、拦阻桩等边境拦阻设施；
（三）未跟群看护造成牲畜家禽越界。
罚款区间 · 「500元以上3000元以下罚款」
-/
def fine_ff80818199e72aa4019a280ed4fa01c9 := inBand 50000 300000
theorem rule_ff80818199e72aa4019a280ed4fa01c9 (fen : Nat) :
    fine_ff80818199e72aa4019a280ed4fa01c9 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff80818199e72aa4019a280ed4fa01c9 49999, fine_ff80818199e72aa4019a280ed4fa01c9 50000, fine_ff80818199e72aa4019a280ed4fa01c9 300000, fine_ff80818199e72aa4019a280ed4fa01c9 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文
第二十二条　依法设立的营运汽车综合性能检测机构应当有与其经营业务相适应的场地和检测厂房，有符合国家标准并经自治区市场监督管理部门计量检定合格的检测设备、仪器，有相应的专业技术人员，并取得自治区市场监督管理部门颁发的计量认证合格证。
营运汽车综合性能检测机构应当自设立之日起十五日内到自治区交通运输主管部门备案。
期限余量 · 「自设立之日起十五日内」
-/
def left_ff80818182d3c73b0182d7e50d200a24 := remaining .day 15
theorem rule_ff80818182d3c73b0182d7e50d200a24 (used : Nat) :
    (∃ r : Int, left_ff80818182d3c73b0182d7e50d200a24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818182d3c73b0182d7e50d200a24 .day 14, left_ff80818182d3c73b0182d7e50d200a24 .day 15, left_ff80818182d3c73b0182d7e50d200a24 .day 16, left_ff80818182d3c73b0182d7e50d200a24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文
第二十三条　邮政企业对具备通邮条件的新用户，应当自办理邮件投递登记之日起十五日内通邮；对不具备通邮条件的新用户，应当将邮件投递至与用户商定的邮件代收点。
期限余量 · 「自办理邮件投递登记之日起十五日内」
-/
def left_ff808181844230ec0185420bb137323a := remaining .day 15
theorem rule_ff808181844230ec0185420bb137323a (used : Nat) :
    (∃ r : Int, left_ff808181844230ec0185420bb137323a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181844230ec0185420bb137323a .day 14, left_ff808181844230ec0185420bb137323a .day 15, left_ff808181844230ec0185420bb137323a .day 16, left_ff808181844230ec0185420bb137323a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文
第二十三条　违反本条例规定，新建、改建、扩建、维修重要经济目标未按照防护标准落实防护措施的，由旗县级以上人民政府人民防空主管部门责令限期改正；逾期不改的，处1万元以上5万元以下罚款；造成损失的，应当依法赔偿损失。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff80818182d3c73b0182d7d064d5097f := inBand 1000000 5000000
theorem rule_ff80818182d3c73b0182d7d064d5097f (fen : Nat) :
    fine_ff80818182d3c73b0182d7d064d5097f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818182d3c73b0182d7d064d5097f 999999, fine_ff80818182d3c73b0182d7d064d5097f 1000000, fine_ff80818182d3c73b0182d7d064d5097f 5000000, fine_ff80818182d3c73b0182d7d064d5097f 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文
第五十八条　违反本条例规定，未进行地震安全性评价或者未按照地震安全性评价报告确定的抗震设防要求进行抗震设防的，由旗县级以上地震工作主管部门或者机构责令限期改正。逾期不改正的，处3万元以上30万元以下的罚款。
罚款区间 · 「3万元以上30万元以下的罚款」
-/
def fine_4028abcc6127779301612892362148d6 := inBand 3000000 30000000
theorem rule_4028abcc6127779301612892362148d6 (fen : Nat) :
    fine_4028abcc6127779301612892362148d6 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_4028abcc6127779301612892362148d6 2999999, fine_4028abcc6127779301612892362148d6 3000000, fine_4028abcc6127779301612892362148d6 30000000, fine_4028abcc6127779301612892362148d6 30000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文
第十六条　公示期间，公民、法人和其他组织对公示内容有异议的，可以向旗县级以上人民政府文化主管部门以书面形式提出。旗县级以上人民政府文化主管部门应当组织复核，并在二十日内将复核结果书面告知异议人。
期限余量 · 「二十日内」
-/
def left_4028abcc612777930161282fcf27734f := remaining .day 20
theorem rule_4028abcc612777930161282fcf27734f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282fcf27734f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161282fcf27734f .day 19, left_4028abcc612777930161282fcf27734f .day 20, left_4028abcc612777930161282fcf27734f .day 21, left_4028abcc612777930161282fcf27734f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文
第二十条　违反本条例第四条规定的，按照下列规定处理：
(一)窃电尚未构成犯罪的，由电力行政管理部门责令停止违法行为，追缴电费并处应交电费五倍以下的罚款；
(二)制造窃电装置的，由质量技术监督部门责令停止违法行为，没收窃电装置及违法所得，并处5000元以上3万元以下的罚款；
(三)出售窃电装置的，由工商行政管理部门责令停止违法行为，没收窃电装置及违法所得，并处5000元以上3万元以下的罚款；
(四)胁迫、指使他人窃电，尚未构成犯罪的，由电力行政管理部门没收违法所得，并处1万元以上5万元以下的罚款；
(五)协助他人窃电或者向他人传授窃电方法，尚未构成犯罪的，由电力行政管理部门责令停止违法行为，没收违法所得，并处2000元以上1万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_4028abcc6127779301612846ab3005c6 := inBand 1000000 5000000
theorem rule_4028abcc6127779301612846ab3005c6 (fen : Nat) :
    fine_4028abcc6127779301612846ab3005c6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612846ab3005c6 999999, fine_4028abcc6127779301612846ab3005c6 1000000, fine_4028abcc6127779301612846ab3005c6 5000000, fine_4028abcc6127779301612846ab3005c6 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文
第四十二条　违反本条例规定，携带动植物病原体进入胡杨林或者引进任何可能造成生态环境破坏的外来物种的，由额济纳旗人民政府林业主管部门或者相关行政主管部门责令停止违法行为，并处5000元以上1万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def fine_ff80808174bf92f10174d7ea589a1061 := inBand 500000 1000000
theorem rule_ff80808174bf92f10174d7ea589a1061 (fen : Nat) :
    fine_ff80808174bf92f10174d7ea589a1061 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff80808174bf92f10174d7ea589a1061 499999, fine_ff80808174bf92f10174d7ea589a1061 500000, fine_ff80808174bf92f10174d7ea589a1061 1000000, fine_ff80808174bf92f10174d7ea589a1061 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第十八条　食品小作坊、小餐饮店、小食杂店在登记证有效期届满需要继续生产经营的，应当在有效期届满前十五个工作日之前到登记部门办理延续手续。登记部门应当自收到登记证延续申请之日起五个工作日内作出是否准予延续的决定。
登记证事项发生变更的，应当自变更之日起十个工作日内向登记部门提出变更申请。对确需变更的，登记部门应当自收到变更申请之日起五个工作日内办理变更手续。
食品小作坊、小餐饮店、小食杂店不再从事食品生产经营的，应当依法向登记部门申请注销登记。登记部门应当自收到注销申请之日起五个工作日内办理注销手续。
期限余量 · 「自变更之日起十个工作日内」
-/
def left_ff8081818c24e05b018cae4c184c24cb := remaining .workday 10
theorem rule_ff8081818c24e05b018cae4c184c24cb (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018cae4c184c24cb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24e05b018cae4c184c24cb .workday 9, left_ff8081818c24e05b018cae4c184c24cb .workday 10, left_ff8081818c24e05b018cae4c184c24cb .workday 11, left_ff8081818c24e05b018cae4c184c24cb .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文
第五十八条　违反本条例规定，收费道口车辆拥堵，高速公路经营者未及时采取应急管理措施的，由盟行政公署、设区的市以上人民政府交通运输主管部门责令改正，可以并处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff808181989c88400198a1c934db3275 := inBand 1000000 3000000
theorem rule_ff808181989c88400198a1c934db3275 (fen : Nat) :
    fine_ff808181989c88400198a1c934db3275 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181989c88400198a1c934db3275 999999, fine_ff808181989c88400198a1c934db3275 1000000, fine_ff808181989c88400198a1c934db3275 3000000, fine_ff808181989c88400198a1c934db3275 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文
第五十条　违反本条例规定，非法出售黑土的，由旗县级以上人民政府市场监督管理、农牧、自然资源等部门按照职责没收非法出售的黑土和违法所得，并处每立方米500元以上5000元以下罚款；明知是非法出售的黑土而购买的，没收非法购买的黑土，并处货值金额一倍以上三倍以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_ff808181927f0e7b01928f1ea14e241a := inBand 50000 500000
theorem rule_ff808181927f0e7b01928f1ea14e241a (fen : Nat) :
    fine_ff808181927f0e7b01928f1ea14e241a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181927f0e7b01928f1ea14e241a 49999, fine_ff808181927f0e7b01928f1ea14e241a 50000, fine_ff808181927f0e7b01928f1ea14e241a 500000, fine_ff808181927f0e7b01928f1ea14e241a 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
