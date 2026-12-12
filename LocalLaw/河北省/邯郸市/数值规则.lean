import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文
第三十四条　犬只留滞场所接收的犬只，自留滞之日起三日内无人认领的，可以按照无主犬处理。
犬只留滞场所对接收的犬只，应当建立接收档案。
期限余量 · 「自留滞之日起三日内」
-/
def left_4028abcc612777930161281d0d145e46 := remaining .day 3
theorem rule_4028abcc612777930161281d0d145e46 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281d0d145e46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161281d0d145e46 .day 2, left_4028abcc612777930161281d0d145e46 .day 3, left_4028abcc612777930161281d0d145e46 .day 4, left_4028abcc612777930161281d0d145e46 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文
第十九条　专项保护规划报送审批前，组织编制机关应当公开征求意见，征求意见时间不得少于三十日。
历史文化名村、传统村落专项保护规划报送审批前，组织编制机关应当征得村民会议或者村民代表会议研究同意。
组织编制机关应当自专项保护规划批准之日起三十日内，通过政府官方网站、报刊、新闻媒体等平台，向社会公布专项保护规划主要内容。
期限余量 · 「自专项保护规划批准之日起三十日内」
-/
def left_ff8081818b287dfc018b45d01e110b61 := remaining .day 30
theorem rule_ff8081818b287dfc018b45d01e110b61 (used : Nat) :
    (∃ r : Int, left_ff8081818b287dfc018b45d01e110b61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818b287dfc018b45d01e110b61 .day 29, left_ff8081818b287dfc018b45d01e110b61 .day 30, left_ff8081818b287dfc018b45d01e110b61 .day 31, left_ff8081818b287dfc018b45d01e110b61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文
第三十条　在城市、镇规划区内，严格控制临时使用建设用地。确需临时使用的，应当向城乡规划主管部门申请办理临时建设用地规划审批手续。城乡规划主管部门应当自受理之日起二十个工作日内作出是否核发临时建设用地规划许可证的决定。
临时建设用地使用期限不得超过二年。确需延长使用期限的，应当在期限届满三十日前向城乡规划主管部门提出申请。延长使用期限只能一次，并不得超过二年。临时建设用地使用期满，使用单位应当无条件清场退地。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_4028abcc6127779301612815d0255696 := remaining .workday 20
theorem rule_4028abcc6127779301612815d0255696 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612815d0255696 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc6127779301612815d0255696 .workday 19, left_4028abcc6127779301612815d0255696 .workday 20, left_4028abcc6127779301612815d0255696 .workday 21, left_4028abcc6127779301612815d0255696 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文
第三十六条　阻挠或者干扰城市供水企业工作人员依法检查、维护、维修、抄表、收费、停水及纠正违章行为工作的，由城市供水行政主管部门按照国家有关规定给予处罚。
阻挠或者干扰供水设施抢修的，责令其改正，可并处五百元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081817f420ac8017f498d56872c86 := inBand 50000 500000
theorem rule_ff8081817f420ac8017f498d56872c86 (fen : Nat) :
    fine_ff8081817f420ac8017f498d56872c86 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081817f420ac8017f498d56872c86 49999, fine_ff8081817f420ac8017f498d56872c86 50000, fine_ff8081817f420ac8017f498d56872c86 500000, fine_ff8081817f420ac8017f498d56872c86 500001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文
第十七条　未经城市供热主管部门批准，热源单位、供热单位不得擅自停业。确需停业，应当在当年供热开始之日起六个月前向城市供热主管部门提出申请，城市供热主管部门应当自收到申请之日起二十个工作日内作出是否批准的决定。
经批准停业的热源单位、供热单位应当对供热范围内的热用户、热费以及设施管护等事宜作出妥善安排，并在当年供热开始之日起三个月前与承接的供热单位完成供热设施及技术档案、用户资料、热费等事项的交接工作，同时书面告知城市供热主管部门。
期限余量 · 「自收到申请之日起二十个工作日内」
-/
def left_ff80818198a7ecd40198c0146b477b5b := remaining .workday 20
theorem rule_ff80818198a7ecd40198c0146b477b5b (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198c0146b477b5b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818198a7ecd40198c0146b477b5b .workday 19, left_ff80818198a7ecd40198c0146b477b5b .workday 20, left_ff80818198a7ecd40198c0146b477b5b .workday 21, left_ff80818198a7ecd40198c0146b477b5b .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文
第五十七条　乘客借用他人专用证件、乘车卡，或者使用伪造、涂改车票、证件、乘车卡的，由市、县级人民政府交通运输主管部门给予警告，可以并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_2c90e5b96c128b4c016daa6bcaa7306b := inBand 20000 50000
theorem rule_2c90e5b96c128b4c016daa6bcaa7306b (fen : Nat) :
    fine_2c90e5b96c128b4c016daa6bcaa7306b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_2c90e5b96c128b4c016daa6bcaa7306b 19999, fine_2c90e5b96c128b4c016daa6bcaa7306b 20000, fine_2c90e5b96c128b4c016daa6bcaa7306b 50000, fine_2c90e5b96c128b4c016daa6bcaa7306b 50001) =
    (false, true, true, false) := by decide

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文
第二十条　在街道及其两侧和公共场地设置的交通、电力、市政公用、通讯、消防、邮政、环境卫生等各类设施，应当保持设施完好和整洁美观。出现破损或者丢失的，产权人或者维护管理单位应当自发现之日起三日内予以维修、更换或者补设。
期限余量 · 「自发现之日起三日内」
-/
def left_ff8081817f3b2e8d017f4998a07f72c8 := remaining .day 3
theorem rule_ff8081817f3b2e8d017f4998a07f72c8 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b2e8d017f4998a07f72c8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817f3b2e8d017f4998a07f72c8 .day 2, left_ff8081817f3b2e8d017f4998a07f72c8 .day 3, left_ff8081817f3b2e8d017f4998a07f72c8 .day 4, left_ff8081817f3b2e8d017f4998a07f72c8 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文
第十七条　城市排水设施覆盖范围内的排水户应当依法向城市排水主管部门申领污水排入排水管网许可证。符合办理条件的，城市排水主管部门应当自受理申请之日起七个工作日内作出决定。
禁止无证排水或者不按许可规定排水。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_ff8081817f420ac8017f499360702de3 := remaining .workday 7
theorem rule_ff8081817f420ac8017f499360702de3 (used : Nat) :
    (∃ r : Int, left_ff8081817f420ac8017f499360702de3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817f420ac8017f499360702de3 .workday 6, left_ff8081817f420ac8017f499360702de3 .workday 7, left_ff8081817f420ac8017f499360702de3 .workday 8, left_ff8081817f420ac8017f499360702de3 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文
第二十三条　当发生严重自然灾害或突发性重大事故时，有关部门为抢险救灾和处理事故需砍伐树木的，可以先行处理，并在三个工作日内向城市绿化行政主管部门报告。
期限余量 · 「三个工作日内」
-/
def left_ff8081818d170a71018d34336cab6968 := remaining .workday 3
theorem rule_ff8081818d170a71018d34336cab6968 (used : Nat) :
    (∃ r : Int, left_ff8081818d170a71018d34336cab6968 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818d170a71018d34336cab6968 .workday 2, left_ff8081818d170a71018d34336cab6968 .workday 3, left_ff8081818d170a71018d34336cab6968 .workday 4, left_ff8081818d170a71018d34336cab6968 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文
第二十二条　违反本条例规定，露天焚烧秸秆、树叶、杂草、垃圾等或者违规燃放烟花爆竹的，由所在地乡（镇）人民政府和街道办事处责令改正，并可以处五百元以上二千元以下罚款。
乡（镇）人民政府和街道办事处尚不能有效承接行政处罚权的，由县（市、区）人民政府指定的监督管理部门予以处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081817b96962b017b9f0de2ec0fd3 := inBand 50000 200000
theorem rule_ff8081817b96962b017b9f0de2ec0fd3 (fen : Nat) :
    fine_ff8081817b96962b017b9f0de2ec0fd3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817b96962b017b9f0de2ec0fd3 49999, fine_ff8081817b96962b017b9f0de2ec0fd3 50000, fine_ff8081817b96962b017b9f0de2ec0fd3 200000, fine_ff8081817b96962b017b9f0de2ec0fd3 200001) =
    (false, true, true, false) := by decide

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文
第四十条　对学生人身损害赔偿的处理，当事人可以协商解决或书面请求学校主管部门进行调解，也可以依法向人民法院提起诉讼。学校主管部门主持调解的，应当在收到书面调解申请书之日起30日内办结。
期限余量 · 「30日内」
-/
def left_4028abcc6127779301612815c8dc568d := remaining .day 30
theorem rule_4028abcc6127779301612815c8dc568d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612815c8dc568d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612815c8dc568d .day 29, left_4028abcc6127779301612815c8dc568d .day 30, left_4028abcc6127779301612815c8dc568d .day 31, left_4028abcc6127779301612815c8dc568d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文
第十三条　居住证申领人应当向居住地公安派出所或者受公安机关委托的社区服务机构提交本人居民身份证、近期相片，以及居住地的住址、就业、就读等证明材料。
对符合居住证办理条件的，居住地公安派出所或者受公安机关委托的社区服务机构应当当场发放居住证。采用IC卡材质的，公安派出所应当自受理之日起十个工作日内发放居住证。属于边远地区、交通不便地区或者情况特殊需要延期的，最长不超过十八个工作日。
对符合居住证办理条件，但申报材料不齐全的，应当一次性告知申请人需要补正的全部内容。对不符合居住证办理条件的，应当即时告知其不予受理的事由。
申请人及相关证明材料出具人应当对上述证明材料的真实性、合法性负责。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_ff8081819cf9f588019d9081a9ed6948 := remaining .workday 10
theorem rule_ff8081819cf9f588019d9081a9ed6948 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f588019d9081a9ed6948 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819cf9f588019d9081a9ed6948 .workday 9, left_ff8081819cf9f588019d9081a9ed6948 .workday 10, left_ff8081819cf9f588019d9081a9ed6948 .workday 11, left_ff8081819cf9f588019d9081a9ed6948 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文
第三十一条　依附于市政设施建设城市供水、排水、燃气、热力、供电、通信等各种管线、杆线的，应当向市政设施行政主管部门提出书面申请，市政设施行政主管部门自受理之日起七个工作日内作出书面决定，经批准后，方可建设。
管线、杆线产权单位对其架设的管线、杆线应当定期检查、养护维修。
期限余量 · 「自受理之日起七个工作日内」
-/
def left_2c90e5b96214c501016247ac85821d7f := remaining .workday 7
theorem rule_2c90e5b96214c501016247ac85821d7f (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c501016247ac85821d7f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_2c90e5b96214c501016247ac85821d7f .workday 6, left_2c90e5b96214c501016247ac85821d7f .workday 7, left_2c90e5b96214c501016247ac85821d7f .workday 8, left_2c90e5b96214c501016247ac85821d7f .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文
第二十九条　涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置核准文件的，由城市管理主管部门责令限期改正，给予警告，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181927f0e7b0192ae60848e6679 := inBand 500000 2000000
theorem rule_ff808181927f0e7b0192ae60848e6679 (fen : Nat) :
    fine_ff808181927f0e7b0192ae60848e6679 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f0e7b0192ae60848e6679 499999, fine_ff808181927f0e7b0192ae60848e6679 500000, fine_ff808181927f0e7b0192ae60848e6679 2000000, fine_ff808181927f0e7b0192ae60848e6679 2000001) =
    (false, true, true, false) := by decide

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文
第二十条　各级公安、检察、审判、工商行政管理等机关在查处违法犯罪活动中依法没收、追缴的文物，要妥善保管，在结案后三十日内，无偿移交当地文物行政管理部门指定的文物收藏单位。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161286985eb281f := remaining .day 30
theorem rule_4028abcc612777930161286985eb281f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286985eb281f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161286985eb281f .day 29, left_4028abcc612777930161286985eb281f .day 30, left_4028abcc612777930161286985eb281f .day 31, left_4028abcc612777930161286985eb281f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文
第十五条　 
违反本条例第六条规定，在禁止使用的时间和区域范围内设计、使用实心粘土砖或者以粘土为原料的墙体材料的，由市、县级建设行政主管部门责令限期改正，并对建设单位处20万元以上50万元以下罚款，对设计单位、施工单位处10万元以上20万元以下罚款，工程监理单位违规签字的，处50万元以上100万元以下罚款。
设计使用实心粘土砖或者以粘土为原料的墙体材料折合标准砖达到50万块以上的，市、县级建设行政主管部门还应当向颁发资质证书的部门建议责令其停业整顿，降低资质等级或者吊销资质证书。
罚款区间 · 「10万元以上20万元以下罚款」
-/
def fine_4028abcc61277793016128078daa4962 := inBand 10000000 20000000
theorem rule_4028abcc61277793016128078daa4962 (fen : Nat) :
    fine_4028abcc61277793016128078daa4962 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_4028abcc61277793016128078daa4962 9999999, fine_4028abcc61277793016128078daa4962 10000000, fine_4028abcc61277793016128078daa4962 20000000, fine_4028abcc61277793016128078daa4962 20000001) =
    (false, true, true, false) := by decide

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文
第三十六条　在村庄主要街道设置影响消防车辆通行的限高架、石墩等障碍物的，由县级公安消防部门责令改正，对单位处以五千元以上五万元以下罚款，对个人处以警告或者五百元以下罚款。拒不改正的，可以强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_2c90e5bb64fa831301657a41f7d90a2c := inBand 500000 5000000
theorem rule_2c90e5bb64fa831301657a41f7d90a2c (fen : Nat) :
    fine_2c90e5bb64fa831301657a41f7d90a2c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5bb64fa831301657a41f7d90a2c 499999, fine_2c90e5bb64fa831301657a41f7d90a2c 500000, fine_2c90e5bb64fa831301657a41f7d90a2c 5000000, fine_2c90e5bb64fa831301657a41f7d90a2c 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文
第二十七条　违反本条例第十九条第二款规定的，由市、县级气象主管机构按照权限责令改正，给予警告，可以并处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819cf9f6cf019d9080f4854bcc := inBand 1000000 5000000
theorem rule_ff8081819cf9f6cf019d9080f4854bcc (fen : Nat) :
    fine_ff8081819cf9f6cf019d9080f4854bcc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819cf9f6cf019d9080f4854bcc 999999, fine_ff8081819cf9f6cf019d9080f4854bcc 1000000, fine_ff8081819cf9f6cf019d9080f4854bcc 5000000, fine_ff8081819cf9f6cf019d9080f4854bcc 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文
第二十五条　违反本条例第二十条规定擅自打井的，由县级以上人民政府水行政主管部门责令其停止违法行为，限期补办有关手续，逾期不补办或者补办未被批准的，责令限期恢复原状；逾期不恢复原状的，代为恢复，所需费用由违法单位或者个人承担，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016128697cc42817 := inBand 1000000 10000000
theorem rule_4028abcc61277793016128697cc42817 (fen : Nat) :
    fine_4028abcc61277793016128697cc42817 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128697cc42817 999999, fine_4028abcc61277793016128697cc42817 1000000, fine_4028abcc61277793016128697cc42817 10000000, fine_4028abcc61277793016128697cc42817 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文
第二十六条　违反本条例规定，水土保持设施未经验收或者验收不合格将生产建设项目投产使用的，由县级以上人民政府水行政主管部门责令停止生产或者使用，直至验收合格，并处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff80808175265dd401765a10309d665c := inBand 5000000 50000000
theorem rule_ff80808175265dd401765a10309d665c (fen : Nat) :
    fine_ff80808175265dd401765a10309d665c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80808175265dd401765a10309d665c 4999999, fine_ff80808175265dd401765a10309d665c 5000000, fine_ff80808175265dd401765a10309d665c 50000000, fine_ff80808175265dd401765a10309d665c 50000001) =
    (false, true, true, false) := by decide

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文
第三十八条　擅自在水网管理范围内兴建建设项目的，责令其纠正违法行为，采取补救措施，可以并处一万元以上五万元以下的罚款；工程设施严重影响防洪的，责令限期拆除，逾期不拆除的强行拆除，所需费用由违法者承担。
未报送有关文件和施工安排，或者未按批准的设计施工的，责令其纠正违法行为。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817f3b2e8d017f49a0c96274a4 := inBand 1000000 5000000
theorem rule_ff8081817f3b2e8d017f49a0c96274a4 (fen : Nat) :
    fine_ff8081817f3b2e8d017f49a0c96274a4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817f3b2e8d017f49a0c96274a4 999999, fine_ff8081817f3b2e8d017f49a0c96274a4 1000000, fine_ff8081817f3b2e8d017f49a0c96274a4 5000000, fine_ff8081817f3b2e8d017f49a0c96274a4 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文
第九条　直接取用水资源的单位或者个人，应当向取水审批机关申请办理取水许可证，未取得取水许可证的，不得取水。但《取水许可和水资源费征收管理条例》中规定不需要办理取水许可证的情形除外。
对取用城市规划区地下水的取水申请，审批机关应当征求城市建设主管部门的意见，城市建设主管部门应当自收到征求意见材料之日起五个工作日内提出意见并转送取水审批机关。
期限余量 · 「自收到征求意见材料之日起五个工作日内」
-/
def left_ff80808175265dd4017699018dad1d9e := remaining .workday 5
theorem rule_ff80808175265dd4017699018dad1d9e (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017699018dad1d9e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80808175265dd4017699018dad1d9e .workday 4, left_ff80808175265dd4017699018dad1d9e .workday 5, left_ff80808175265dd4017699018dad1d9e .workday 6, left_ff80808175265dd4017699018dad1d9e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文
第十九条　违反本条例规定，有占用、堵塞、封闭消防车通道，妨碍消防车通行行为的，责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。经责令改正拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181971b86bf019761e00b537a5d := inBand 500000 5000000
theorem rule_ff808181971b86bf019761e00b537a5d (fen : Nat) :
    fine_ff808181971b86bf019761e00b537a5d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181971b86bf019761e00b537a5d 499999, fine_ff808181971b86bf019761e00b537a5d 500000, fine_ff808181971b86bf019761e00b537a5d 5000000, fine_ff808181971b86bf019761e00b537a5d 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文
第三十五条　违反本条例第二十四条规定有下列行为之一的，由市、县（区）人民政府水行政主管部门依据职权，责令停止违法行为，限期采取补救措施，并处二万元以上十万元以下的罚款；情节严重的，吊销其取水许可证：
（一）未经批准擅自取水的；
（二）未依照批准的取水许可规定条件取水的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_4028abcc6127779301612816785d572f := inBand 2000000 10000000
theorem rule_4028abcc6127779301612816785d572f (fen : Nat) :
    fine_4028abcc6127779301612816785d572f fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612816785d572f 1999999, fine_4028abcc6127779301612816785d572f 2000000, fine_4028abcc6127779301612816785d572f 10000000, fine_4028abcc6127779301612816785d572f 10000001) =
    (false, true, true, false) := by decide

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文
第十三条　燃气工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况报所在地燃气行政主管部门备案。
燃气工程竣工未经验收或者经验收不合格的，不得投入使用。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081819cf9f6cf019d907fab204bbc := remaining .day 15
theorem rule_ff8081819cf9f6cf019d907fab204bbc (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019d907fab204bbc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819cf9f6cf019d907fab204bbc .day 14, left_ff8081819cf9f6cf019d907fab204bbc .day 15, left_ff8081819cf9f6cf019d907fab204bbc .day 16, left_ff8081819cf9f6cf019d907fab204bbc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文
第二十条　违反本条例规定，在建筑物的公共门厅、疏散通道、楼梯间、安全出口、人员密集场所以及住宅、宿舍、办公楼等非集中充电的室内场所停放电动自行车或者为电动自行车充电，危害消防公共安全的，由消防救援机构责令改正；拒不改正的，对经营性单位处二千元以上一万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181915044450191692bd93d30a1 := inBand 200000 1000000
theorem rule_ff808181915044450191692bd93d30a1 (fen : Nat) :
    fine_ff808181915044450191692bd93d30a1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181915044450191692bd93d30a1 199999, fine_ff808181915044450191692bd93d30a1 200000, fine_ff808181915044450191692bd93d30a1 1000000, fine_ff808181915044450191692bd93d30a1 1000001) =
    (false, true, true, false) := by decide

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文
第二十六条　电梯维护保养单位应当在开展业务的所在县（市、区，丛台区、邯山区、复兴区、经济技术开发区视为一个业务所在地）配备固定的办公场所、必要的仪器设备和交通工具，并且将单位名称、主要负责人、资质范围、办公地点、维护保养人员、应急救援电话号码等信息报所在地特种设备安全监督管理部门备案。相关信息发生变更的，应当自变更之日起三十日内办理变更备案。
期限余量 · 「自变更之日起三十日内」
-/
def left_2c90e5b96a292396016bc126711d2dbc := remaining .day 30
theorem rule_2c90e5b96a292396016bc126711d2dbc (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016bc126711d2dbc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96a292396016bc126711d2dbc .day 29, left_2c90e5b96a292396016bc126711d2dbc .day 30, left_2c90e5b96a292396016bc126711d2dbc .day 31, left_2c90e5b96a292396016bc126711d2dbc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文
第十三条　县级承担平安建设职能的领导机构应当自受理申报、举荐之日起三十日内作出确认或者不予确认的决定。对拟确认的见义勇为人员，承担平安建设职能的领导机构应当依法进行公示后发给确认证书。决定不予确认的，应当向申请人、举荐人书面说明理由。情况复杂、争议较大的，应当组织专家评审，并可以延长至六十日。需要以公安机关等有关部门的处理结论、鉴定结论等作为确认依据的，出具结论时间不计入确认期。
承担平安建设职能的领导机构发现拟确认的见义勇为人员可能符合烈士评定条件的，应当及时告知申报人、举荐人，并按规定将材料移交相关部门。
期限余量 · 「自受理申报、举荐之日起三十日内」
-/
def left_ff8081818c24e05b018ca538a6960270 := remaining .day 30
theorem rule_ff8081818c24e05b018ca538a6960270 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca538a6960270 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24e05b018ca538a6960270 .day 29, left_ff8081818c24e05b018ca538a6960270 .day 30, left_ff8081818c24e05b018ca538a6960270 .day 31, left_ff8081818c24e05b018ca538a6960270 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文
第二十二条　违反本条例第十二条第三项规定，擅自移动、损毁保护标志或者界桩的，由市、县级人民政府水行政主管部门依据职权，责令其纠正违法行为，赔偿损失，采取补救措施，可以并处三百元以上五万元以下的罚款。
罚款区间 · 「三百元以上五万元以下的罚款」
-/
def fine_ff8081817a388fca017a5ff520c8257f := inBand 30000 5000000
theorem rule_ff8081817a388fca017a5ff520c8257f (fen : Nat) :
    fine_ff8081817a388fca017a5ff520c8257f fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 4970000 :=
  offset_iff 30000 5000000 fen (by decide)
example : (fine_ff8081817a388fca017a5ff520c8257f 29999, fine_ff8081817a388fca017a5ff520c8257f 30000, fine_ff8081817a388fca017a5ff520c8257f 5000000, fine_ff8081817a388fca017a5ff520c8257f 5000001) =
    (false, true, true, false) := by decide

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文
第十八条　在河道、渠道内新建、改建或者扩建排水口的，其工程建设方案必须经有管辖权的水行政主管部门审查同意；排水管理涉及其他部门的，水行政主管部门应当与有关部门共同审查。申报审查的工程建设方案应当附具下列文件：
（一）项目申请书；
（二）建设项目所依据的文件和排水设计方案；
（三）建设项目对防洪工程设施安全的影响及拟采取的补救措施。
受理前款工程建设方案审查的水行政主管部门应当自受理申请之日起二十日内作出决定。
本条例实施前设置的排水口，设置单位应当到有管辖权的水行政主管部门申报登记；对不符合防洪安全要求的，由设置单位负责改造。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc612777930161281d066f5e3d := remaining .day 20
theorem rule_4028abcc612777930161281d066f5e3d (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281d066f5e3d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161281d066f5e3d .day 19, left_4028abcc612777930161281d066f5e3d .day 20, left_4028abcc612777930161281d066f5e3d .day 21, left_4028abcc612777930161281d066f5e3d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文
第十八条　审计、监察机关和检察机关在依法行使监督职权时，针对预防单位存在的突出问题，应当提出审计意见、监察建议和检察建议，并制发建议书，同时抄送其上级机关或者主管部门，督促整改。
预防单位自收到建议书之日起三十日内，应当将整改情况书面反馈提出建议的机关。
期限余量 · 「自收到建议书之日起三十日内」
-/
def left_4028abcc61277793016128064a9c47fb := remaining .day 30
theorem rule_4028abcc61277793016128064a9c47fb (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128064a9c47fb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128064a9c47fb .day 29, left_4028abcc61277793016128064a9c47fb .day 30, left_4028abcc61277793016128064a9c47fb .day 31, left_4028abcc61277793016128064a9c47fb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
