import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文
第二十七条　违反本条例规定，有下列行为之一的，由市绿化东西山管理机构予以行政处罚：
（一）林权单位未履行管护职责造成林木损失的，责令限期补植补种，逾期不补植补种的，处以损失额度一倍以上三倍以下的罚款；
（二）在林地倾倒、堆放垃圾的，责令限期恢复原状，赔偿损失，并处恢复植被所需费用一倍以上五倍以下的罚款；
（三）毁坏林业基础设施的，责令其赔偿损失，并处损失金额一倍以上三倍以下的罚款；
（四）非法进行挖砂、取土、开山采石、采矿、烧石灰以及进行石料加工，对森林、林木造成毁坏的，责令停止违法行为，依法赔偿损失，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款；对森林、林木未造成毁坏或者被开垦的林地上没有森林、林木的，限期恢复原状，可以处非法开垦林地每平方米十元以下的罚款；
（五）在林地上非法修建建（构）筑物的，责令限期拆除，致使森林、林木损毁的，依法赔偿损失，补种毁坏株树一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款;对森林、林木未造成毁坏或者被占用的林地没有森林、林木的,限期恢复原状,可以处非法占用林地每平方米十元以上三十元以下的罚款。
罚款区间 · 「十元以上三十元以下的罚款」
-/
def fine_4028abcc612777930161287ac2e53744 := inBand 1000 3000
theorem rule_4028abcc612777930161287ac2e53744 (fen : Nat) :
    fine_4028abcc612777930161287ac2e53744 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (fine_4028abcc612777930161287ac2e53744 999, fine_4028abcc612777930161287ac2e53744 1000, fine_4028abcc612777930161287ac2e53744 3000, fine_4028abcc612777930161287ac2e53744 3001) =
    (false, true, true, false) := by decide

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文
第三十九条　违反本条例规定，建设单位擅自改变以划拨方式取得配建中小学校、幼儿园建设用地用途的，由国土行政部门责令交还土地，并处非法占用土地每平方米十元以上三十元以下罚款。
罚款区间 · 「十元以上三十元以下罚款」
-/
def fine_4028abcc612777930161281b02e35c14 := inBand 1000 3000
theorem rule_4028abcc612777930161281b02e35c14 (fen : Nat) :
    fine_4028abcc612777930161281b02e35c14 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (fine_4028abcc612777930161281b02e35c14 999, fine_4028abcc612777930161281b02e35c14 1000, fine_4028abcc612777930161281b02e35c14 3000, fine_4028abcc612777930161281b02e35c14 3001) =
    (false, true, true, false) := by decide

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文
第十六条　违反本办法，出租中小学校教学用地或者以其他方式改变用途，非法谋利的，由土地行政管理部门责令限期改正，没收违法所得，并可处每平方米10元以上30元以下的罚款；对学校主要负责人，由上级主管部门给予行政处分，构成犯罪的，依法追究刑事责任。
罚款区间 · 「10元以上30元以下的罚款」
-/
def fine_4028abcc612777930161281d65ea5eac := inBand 1000 3000
theorem rule_4028abcc612777930161281d65ea5eac (fen : Nat) :
    fine_4028abcc612777930161281d65ea5eac fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (fine_4028abcc612777930161281d65ea5eac 999, fine_4028abcc612777930161281d65ea5eac 1000, fine_4028abcc612777930161281d65ea5eac 3000, fine_4028abcc612777930161281d65ea5eac 3001) =
    (false, true, true, false) := by decide

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文
第十一条　市人民政府、市中级人民法院、市人民检察院依据本规定向市人民代表大会常务委员会报告的重大事项，经常务委员会会议审议后不需作出决议、决定的，由常务委员会办公厅在会议闭会后10日内将审议意见反馈给报告的机关。
期限余量 · 「10日内」
-/
def left_4028abcc612777930161281aa1cc5ba5 := remaining .day 10
theorem rule_4028abcc612777930161281aa1cc5ba5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281aa1cc5ba5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161281aa1cc5ba5 .day 9, left_4028abcc612777930161281aa1cc5ba5 .day 10, left_4028abcc612777930161281aa1cc5ba5 .day 11, left_4028abcc612777930161281aa1cc5ba5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文
第十九条　单位名称、地址和其他相关信息发生变更的，应当自变更之日起30日内由单位到市住房公积金管理中心办理变更手续。
期限余量 · 「自变更之日起30日内」
-/
def left_4028abcc612777930161281385e75417 := remaining .day 30
theorem rule_4028abcc612777930161281385e75417 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281385e75417 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161281385e75417 .day 29, left_4028abcc612777930161281385e75417 .day 30, left_4028abcc612777930161281385e75417 .day 31, left_4028abcc612777930161281385e75417 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文
第五十三条　举办高危险性体育赛事活动和经营高危险性体育项目，应当符合国家规定，并向县（市、区）人民政府体育行政部门提出申请。县（市、区）人民政府体育行政部门应当自收到申请之日起三十日内进行实地核查，并作出批准或者不予批准的决定。
高危险性体育赛事活动、高危险性体育项目按照国务院体育行政部门公布的目录进行认定。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8081818a1cb709018a4057d72d3137 := remaining .day 30
theorem rule_ff8081818a1cb709018a4057d72d3137 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb709018a4057d72d3137 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a1cb709018a4057d72d3137 .day 29, left_ff8081818a1cb709018a4057d72d3137 .day 30, left_ff8081818a1cb709018a4057d72d3137 .day 31, left_ff8081818a1cb709018a4057d72d3137 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文
第二十二条　体育设施的管理单位或者个人应当向所在地体育行政主管部门办理体育设施登记手续。
新建、改建、扩建体育设施的，应当在竣工验收后30日内向所在地体育行政主管部门办理登记手续。
期限余量 · 「30日内」
-/
def left_4028abcc61277793016128757c083363 := remaining .day 30
theorem rule_4028abcc61277793016128757c083363 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128757c083363 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128757c083363 .day 29, left_4028abcc61277793016128757c083363 .day 30, left_4028abcc61277793016128757c083363 .day 31, left_4028abcc61277793016128757c083363 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文
第三十三条　违反本办法，在学校门前设立集贸市场和流动摊点的，由工商行政管理、市容主管部门予以取缔，并处一百元以上二千元以下罚款。
罚款区间 · 「一百元以上二千元以下罚款」
-/
def fine_4028abcc6127779301612871e77e2ff4 := inBand 10000 200000
theorem rule_4028abcc6127779301612871e77e2ff4 (fen : Nat) :
    fine_4028abcc6127779301612871e77e2ff4 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (fine_4028abcc6127779301612871e77e2ff4 9999, fine_4028abcc6127779301612871e77e2ff4 10000, fine_4028abcc6127779301612871e77e2ff4 200000, fine_4028abcc6127779301612871e77e2ff4 200001) =
    (false, true, true, false) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第四十五条　违反本条例规定，有下列行为之一的，按下列规定处罚：
（一）擅自闭园的，责令改正，并处以500元以上2000元以下罚款；
（二）车辆未经批准进入公园的，责令改正；拒不改正的，可处以50元以上100元以下罚款；
（三）在公园内从事商业服务的经营者擅自扩大经营面积或者搭建经营设施的，责令限期改正，并处以500元以上2000元以下罚款。
罚款区间 · 「50元以上100元以下罚款」
-/
def fine_4028abcc6127779301612877a0773592 := inBand 5000 10000
theorem rule_4028abcc6127779301612877a0773592 (fen : Nat) :
    fine_4028abcc6127779301612877a0773592 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_4028abcc6127779301612877a0773592 4999, fine_4028abcc6127779301612877a0773592 5000, fine_4028abcc6127779301612877a0773592 10000, fine_4028abcc6127779301612877a0773592 10001) =
    (false, true, true, false) := by decide

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文
第二十三条　违反本条例规定，以侵占、损毁或者擅自移动、改变等方式干扰、破坏地下水资源监测设施、设备或者指使干扰、破坏地下水资源监测设施、设备的，由水行政主管部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff808181a1440bbc01a180a0a7c81555 := inBand 2000000 20000000
theorem rule_ff808181a1440bbc01a180a0a7c81555 (fen : Nat) :
    fine_ff808181a1440bbc01a180a0a7c81555 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181a1440bbc01a180a0a7c81555 1999999, fine_ff808181a1440bbc01a180a0a7c81555 2000000, fine_ff808181a1440bbc01a180a0a7c81555 20000000, fine_ff808181a1440bbc01a180a0a7c81555 20000001) =
    (false, true, true, false) := by decide

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文
第十二条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定书之日起三日内，向同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内作出决定，并书面通知其负责人和主管机关。
期限余量 · 「自接到决定书之日起三日内」
-/
def left_4028abcc612777930161287832ad3608 := remaining .day 3
theorem rule_4028abcc612777930161287832ad3608 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287832ad3608 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161287832ad3608 .day 2, left_4028abcc612777930161287832ad3608 .day 3, left_4028abcc612777930161287832ad3608 .day 4, left_4028abcc612777930161287832ad3608 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文
第三十八条　收留的犬只自被收留之日起三十日内无人领养的，视为无主犬只。
无主犬只和检疫不合格的犬只由公安机关犬只留检机构按照有关规定处理。
期限余量 · 「自被收留之日起三十日内」
-/
def left_ff8080817321d5560173327c9b510e31 := remaining .day 30
theorem rule_ff8080817321d5560173327c9b510e31 (used : Nat) :
    (∃ r : Int, left_ff8080817321d5560173327c9b510e31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080817321d5560173327c9b510e31 .day 29, left_ff8080817321d5560173327c9b510e31 .day 30, left_ff8080817321d5560173327c9b510e31 .day 31, left_ff8080817321d5560173327c9b510e31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文
第二十一条　民政部门应当自受理申请之日起二十日内，对申请人提交的材料进行书面审查并实地查验；符合条件的，颁发设立许可证；不符合条件的，应当书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc612777930161281cd5375e07 := remaining .day 20
theorem rule_4028abcc612777930161281cd5375e07 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281cd5375e07 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161281cd5375e07 .day 19, left_4028abcc612777930161281cd5375e07 .day 20, left_4028abcc612777930161281cd5375e07 .day 21, left_4028abcc612777930161281cd5375e07 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文
第十九条　乡（镇）人民政府对新批宅基地和建房规划审批，实行合并办理。
乡（镇）人民政府应当自收到村级组织报送的材料之日起五个工作日内，安排人员到现场核查，并对申请材料等进行审查。
经审查符合申请条件的，乡（镇）人民政府应当在五个工作日内核发乡村建设规划许可证和农村宅基地批准书；不予批准的，应当书面说明理由。审批情况应当向县（市、区）人民政府农业农村和自然资源部门备案。
期限余量 · 「自收到村级组织报送的材料之日起五个工作日内」
-/
def left_ff8081817f3b9178017f6239f5885e61 := remaining .workday 5
theorem rule_ff8081817f3b9178017f6239f5885e61 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f6239f5885e61 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817f3b9178017f6239f5885e61 .workday 4, left_ff8081817f3b9178017f6239f5885e61 .workday 5, left_ff8081817f3b9178017f6239f5885e61 .workday 6, left_ff8081817f3b9178017f6239f5885e61 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文
第四十九条　违反本条例规定，有下列情形之一的，由卫生健康主管部门处一万元以上五万元以下罚款：
（一）医疗机构不按照规定与急救中心（站）、急救网络医院交接患者信息或者拒不接收转运的患者；
（二）急救中心（站）、急救网络医院擅自停业、终止服务。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808177e757ac0177f73d9ced0ee6 := inBand 1000000 5000000
theorem rule_ff80808177e757ac0177f73d9ced0ee6 (fen : Nat) :
    fine_ff80808177e757ac0177f73d9ced0ee6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808177e757ac0177f73d9ced0ee6 999999, fine_ff80808177e757ac0177f73d9ced0ee6 1000000, fine_ff80808177e757ac0177f73d9ced0ee6 5000000, fine_ff80808177e757ac0177f73d9ced0ee6 5000001) =
    (false, true, true, false) := by decide

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文
第十八条　尚未列入保护名录，市、县（市、区）人民政府初步确认具有保护价值的，应当确定为预先保护对象，并自确定之日起十个工作日内向所有权人、使用人发出预先保护通知，书面告知其应当采取的保护措施。
预先保护期为六个月，自发出预先保护通知书之日起开始计算。在预先保护期内，任何单位和个人不得损坏、擅自迁移、拆除预先保护对象。市住房和城乡建设主管部门会同市文物主管部门应当在预先保护期内，经专家论证、公示等程序，向市人民政府提出将预先保护对象列入保护名录的建议。
预先保护期满未被列入保护名录的，预先保护失效。
红色文化遗址与工业遗产的保护按照国家和省有关规定执行。
期限余量 · 「自确定之日起十个工作日内」
-/
def left_ff80818187c29620018804e1f1834749 := remaining .workday 10
theorem rule_ff80818187c29620018804e1f1834749 (used : Nat) :
    (∃ r : Int, left_ff80818187c29620018804e1f1834749 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818187c29620018804e1f1834749 .workday 9, left_ff80818187c29620018804e1f1834749 .workday 10, left_ff80818187c29620018804e1f1834749 .workday 11, left_ff80818187c29620018804e1f1834749 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文
第二十二条　建设单位应当在工程主体竣工后墙体隐蔽前，按照属地原则，向市新型墙体材料管理机构或者县（市）新型墙体材料行政主管部门申请现场验收使用新型墙体材料情况。市新型墙体材料管理机构或者县（市）新型墙体材料行政主管部门应当自接到申请之日起五个工作日内完成现场验收，并出具验收报告。
期限余量 · 「自接到申请之日起五个工作日内」
-/
def left_ff80808177e757ac0177fb27b7901204 := remaining .workday 5
theorem rule_ff80808177e757ac0177fb27b7901204 (used : Nat) :
    (∃ r : Int, left_ff80808177e757ac0177fb27b7901204 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80808177e757ac0177fb27b7901204 .workday 4, left_ff80808177e757ac0177fb27b7901204 .workday 5, left_ff80808177e757ac0177fb27b7901204 .workday 6, left_ff80808177e757ac0177fb27b7901204 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文
第二十七条　违反本条例第二十二条规定，建设单位未按保护要求实施保护的，责令限期改正，逾期不改的，处以每株五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc612777930161281c796d5da2 := inBand 500000 5000000
theorem rule_4028abcc612777930161281c796d5da2 (fen : Nat) :
    fine_4028abcc612777930161281c796d5da2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc612777930161281c796d5da2 499999, fine_4028abcc612777930161281c796d5da2 500000, fine_4028abcc612777930161281c796d5da2 5000000, fine_4028abcc612777930161281c796d5da2 5000001) =
    (false, true, true, false) := by decide

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文
第十八条　违反本办法第八条第二款规定未按规划组织实施的，由商业网点主管部门责令建设单位限期改正，并可以处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_4028abcc612777930161287841ba3611 := inBand 2000000 10000000
theorem rule_4028abcc612777930161287841ba3611 (fen : Nat) :
    fine_4028abcc612777930161287841ba3611 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161287841ba3611 1999999, fine_4028abcc612777930161287841ba3611 2000000, fine_4028abcc612777930161287841ba3611 10000000, fine_4028abcc612777930161287841ba3611 10000001) =
    (false, true, true, false) := by decide

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文
第十六条　城乡建设档案管理机构在收到符合规定要求的建设工程档案后，应当在三个工作日内核发建设工程档案合格证。
期限余量 · 「三个工作日内」
-/
def left_ff80818199e72d6e019a56bb8ac82d14 := remaining .workday 3
theorem rule_ff80818199e72d6e019a56bb8ac82d14 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a56bb8ac82d14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818199e72d6e019a56bb8ac82d14 .workday 2, left_ff80818199e72d6e019a56bb8ac82d14 .workday 3, left_ff80818199e72d6e019a56bb8ac82d14 .workday 4, left_ff80818199e72d6e019a56bb8ac82d14 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文
第二十八条　违反本条例第二十三条规定的，由市、县（市、区）人民政府城乡环境卫生主管部门责令限期改正，并处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808081736bb19d01740b1206a156a5 := inBand 200000 1000000
theorem rule_ff808081736bb19d01740b1206a156a5 (fen : Nat) :
    fine_ff808081736bb19d01740b1206a156a5 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808081736bb19d01740b1206a156a5 199999, fine_ff808081736bb19d01740b1206a156a5 200000, fine_ff808081736bb19d01740b1206a156a5 1000000, fine_ff808081736bb19d01740b1206a156a5 1000001) =
    (false, true, true, false) := by decide

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文
第四十六条　违反本办法规定，有下列行为之一的，责令停止违法行为，可以处以三千元以上三万元以下罚款；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予处分：
（一）违反城市供水发展规划及其年度建设计划兴建城市供水工程的；
（二）未按照国家规定的技术标准和规范进行城市供水工程设计或者施工的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff80818199e72d6e019a56baafcb2cfc := inBand 300000 3000000
theorem rule_ff80818199e72d6e019a56baafcb2cfc (fen : Nat) :
    fine_ff80818199e72d6e019a56baafcb2cfc fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80818199e72d6e019a56baafcb2cfc 299999, fine_ff80818199e72d6e019a56baafcb2cfc 300000, fine_ff80818199e72d6e019a56baafcb2cfc 3000000, fine_ff80818199e72d6e019a56baafcb2cfc 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文
第四十四条　违反本条例规定，热用户有下列行为之一的，由供热行政主管部门按下列规定处罚：
（一）损坏或者擅自移动、拆除供热设施的，责令恢复原状；造成损失的，依法赔偿；
（二）热用户所属的供热设施，因设计安装或者失修，影响供热质量或者造成跑、冒、滴、漏事故未及时排除的，责令限期修复；造成损失的，依法赔偿；
（三）未经批准擅自接通供热管道的，责令限期拆除；拒不拆除的，对单位可处以5000元以上5万元以下的罚款，对个人可处以500元以上5000元以下罚款；
（四）擅自在供热设施上安装使用热交换器、散热器、取水装置的，责令限期拆除；造成损失的，热用户应当按应交供热费总额的百分之五十以上百分之一百以下予以赔偿。
罚款区间 · 「5000元以上5万元以下的罚款」
-/
def fine_4028abcc6127779301612871e3462fef := inBand 500000 5000000
theorem rule_4028abcc6127779301612871e3462fef (fen : Nat) :
    fine_4028abcc6127779301612871e3462fef fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612871e3462fef 499999, fine_4028abcc6127779301612871e3462fef 500000, fine_4028abcc6127779301612871e3462fef 5000000, fine_4028abcc6127779301612871e3462fef 5000001) =
    (false, true, true, false) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文
第六十八条　违反本条例规定，地下管线产权单位或者管理单位未履行日常维护管理职责的，由市城市管理主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161281cd1245e03 := inBand 1000000 3000000
theorem rule_4028abcc612777930161281cd1245e03 (fen : Nat) :
    fine_4028abcc612777930161281cd1245e03 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161281cd1245e03 999999, fine_4028abcc612777930161281cd1245e03 1000000, fine_4028abcc612777930161281cd1245e03 3000000, fine_4028abcc612777930161281cd1245e03 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文
第二十一条　办理商品房初始登记，房地产开发企业应当提供相关资料，并提出申请。
房产管理部门应当自受理申请之日起三十个工作日内办理完毕，发放初始登记房屋所有权证书，并予以公告。
期限余量 · 「自受理申请之日起三十个工作日内」
-/
def left_4028abcc6127779301612870802d2e9b := remaining .workday 30
theorem rule_4028abcc6127779301612870802d2e9b (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612870802d2e9b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc6127779301612870802d2e9b .workday 29, left_4028abcc6127779301612870802d2e9b .workday 30, left_4028abcc6127779301612870802d2e9b .workday 31, left_4028abcc6127779301612870802d2e9b .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文
第三十四条　城市排水实行许可制度。
排水户向城市排水设施排放污水，应当按照国家规定，申请领取城市排水许可证。市城市排水主管部门应当自受理申请之日起20日内作出决定。对符合条件的，予以核发城市排水许可证；对不符合条件的，应当书面说明理由。
期限余量 · 「自受理申请之日起20日内」
-/
def left_4028abcc61277793016128197cd25a56 := remaining .day 20
theorem rule_4028abcc61277793016128197cd25a56 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128197cd25a56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128197cd25a56 .day 19, left_4028abcc61277793016128197cd25a56 .day 20, left_4028abcc61277793016128197cd25a56 .day 21, left_4028abcc61277793016128197cd25a56 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文
第三十八条　违反本条例规定，在城市桥梁安全保护范围内和桥下空间实施违法行为的，由城市桥梁管理机构责令停止违法行为，限期改正，并可处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161281c83075dae := inBand 1000000 3000000
theorem rule_4028abcc612777930161281c83075dae (fen : Nat) :
    fine_4028abcc612777930161281c83075dae fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161281c83075dae 999999, fine_4028abcc612777930161281c83075dae 1000000, fine_4028abcc612777930161281c83075dae 3000000, fine_4028abcc612777930161281c83075dae 3000001) =
    (false, true, true, false) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第二十条　建设单位按照规划代征的城市公共绿化用地，应当自土地手续办理完毕之日起三十日内移交市、县（市）人民政府城市绿化主管部门组织建设和管理。
代征的城市公共绿化用地不得挪作他用。
期限余量 · 「自土地手续办理完毕之日起三十日内」
-/
def left_ff808181844232f701852d65de1f7217 := remaining .day 30
theorem rule_ff808181844232f701852d65de1f7217 (used : Nat) :
    (∃ r : Int, left_ff808181844232f701852d65de1f7217 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844232f701852d65de1f7217 .day 29, left_ff808181844232f701852d65de1f7217 .day 30, left_ff808181844232f701852d65de1f7217 .day 31, left_ff808181844232f701852d65de1f7217 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文
第二十九条　违反本条例规定，擅自停止使用节水设施的，由城市节约用水主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808177e75f88017824111b7d3c37 := inBand 1000000 5000000
theorem rule_ff80808177e75f88017824111b7d3c37 (fen : Nat) :
    fine_ff80808177e75f88017824111b7d3c37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808177e75f88017824111b7d3c37 999999, fine_ff80808177e75f88017824111b7d3c37 1000000, fine_ff80808177e75f88017824111b7d3c37 5000000, fine_ff80808177e75f88017824111b7d3c37 5000001) =
    (false, true, true, false) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文
第二十八条　违反本条例规定，有下列行为之一的，由市城市道路主管部门责令限期改正；造成损失的，依法承担赔偿责任，并可处以罚款：
（一）未在城市道路施工现场设置明显施工标志、安全设施的，可处一千元以上三千元以下罚款；
（二）擅自挖掘、占用城市道路的，可处一万元以上二万元以下罚款；
（三）紧急抢修埋设在城市道路下的管线，不按照规定补办审批手续的，可处三千元以上五千元以下罚款；
（四）未按照批准的位置、面积、期限占用或者挖掘城市道路或者需要移动位置、扩大面积、延长时间，未提前办理变更审批手续的，可处五千元以上一万元以下罚款；
（五）城市道路设置的井盖丢失、损坏未及时补盖的，可处一千元以上三千元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_4028abcc61277793016128713cad2f54 := inBand 1000000 2000000
theorem rule_4028abcc61277793016128713cad2f54 (fen : Nat) :
    fine_4028abcc61277793016128713cad2f54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc61277793016128713cad2f54 999999, fine_4028abcc61277793016128713cad2f54 1000000, fine_4028abcc61277793016128713cad2f54 2000000, fine_4028abcc61277793016128713cad2f54 2000001) =
    (false, true, true, false) := by decide

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文
第三十八条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由县级以上地方人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff808181a1440bbc01a1809ca2f41538 := inBand 200000 2000000
theorem rule_ff808181a1440bbc01a1809ca2f41538 (fen : Nat) :
    fine_ff808181a1440bbc01a1809ca2f41538 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181a1440bbc01a1809ca2f41538 199999, fine_ff808181a1440bbc01a1809ca2f41538 200000, fine_ff808181a1440bbc01a1809ca2f41538 2000000, fine_ff808181a1440bbc01a1809ca2f41538 2000001) =
    (false, true, true, false) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第二十条　客运出租汽车经营者应当自办结营运手续之日起十日内到公安机关办理营运车辆和驾驶员治安备案手续。
期限余量 · 「自办结营运手续之日起十日内」
-/
def left_ff8081817dc68a44017dc74e2ed80530 := remaining .day 10
theorem rule_ff8081817dc68a44017dc74e2ed80530 (used : Nat) :
    (∃ r : Int, left_ff8081817dc68a44017dc74e2ed80530 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817dc68a44017dc74e2ed80530 .day 9, left_ff8081817dc68a44017dc74e2ed80530 .day 10, left_ff8081817dc68a44017dc74e2ed80530 .day 11, left_ff8081817dc68a44017dc74e2ed80530 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文
第五十三条　未及时清除积雪的，由市容环境卫生主管部门给予警告；拒不改正的，可处以二十元以上三百元以下罚款。
罚款区间 · 「二十元以上三百元以下罚款」
-/
def fine_4028abcc6127779301612879251c3686 := inBand 2000 30000
theorem rule_4028abcc6127779301612879251c3686 (fen : Nat) :
    fine_4028abcc6127779301612879251c3686 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 28000 :=
  offset_iff 2000 30000 fen (by decide)
example : (fine_4028abcc6127779301612879251c3686 1999, fine_4028abcc6127779301612879251c3686 2000, fine_4028abcc6127779301612879251c3686 30000, fine_4028abcc6127779301612879251c3686 30001) =
    (false, true, true, false) := by decide

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文
第三十二条　违反本办法规定，有下列情形之一的，由规划行政部门责令限期改正；逾期不改正的，处1000元以上5000元以下罚款：
（一）擅自转让户外广告设施阵地使用权的；
（二）对户外广告设施阵地不进行日常维修，影响其安全、整洁、完好的；
（三）户外广告设施阵地空置超过二十日，设置人未发布临时性公益广告的。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_4028abcc612777930161287094432eae := inBand 100000 500000
theorem rule_4028abcc612777930161287094432eae (fen : Nat) :
    fine_4028abcc612777930161287094432eae fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161287094432eae 99999, fine_4028abcc612777930161287094432eae 100000, fine_4028abcc612777930161287094432eae 500000, fine_4028abcc612777930161287094432eae 500001) =
    (false, true, true, false) := by decide

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文
第三十七条　违反本条例规定，露天烧烤经营的，由有关行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def fine_4028855b61cc679a0161cc7b57490095 := inBand 50000 2000000
theorem rule_4028855b61cc679a0161cc7b57490095 (fen : Nat) :
    fine_4028855b61cc679a0161cc7b57490095 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (fine_4028855b61cc679a0161cc7b57490095 49999, fine_4028855b61cc679a0161cc7b57490095 50000, fine_4028855b61cc679a0161cc7b57490095 2000000, fine_4028855b61cc679a0161cc7b57490095 2000001) =
    (false, true, true, false) := by decide

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文
第二十三条　任何单位或者个人发现地下文物和其他国有文物，应当保护现场，立即报告当地文物主管部门。文物主管部门接到报告后，如无特殊情况，应当在二十四小时内赶赴现场，并在七日内提出处理意见。必要时，文物主管部门可以报请当地人民政府通知公安机关协助保护现场。发现重要文物的，依法逐级报告上级文物主管部门。任何单位或者个人发现文物不得隐匿不报或者拒不上交。
期限余量 · 「七日内」
-/
def left_4028abcc6127779301612870b3b72ecc := remaining .day 7
theorem rule_4028abcc6127779301612870b3b72ecc (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612870b3b72ecc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612870b3b72ecc .day 6, left_4028abcc6127779301612870b3b72ecc .day 7, left_4028abcc6127779301612870b3b72ecc .day 8, left_4028abcc6127779301612870b3b72ecc .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文
第二十条　违反本条例第十一条规定之一的，由市文物行政管理部门予以警告，并可处50元以上500元以下罚款；造成损失的，赔偿损失。
罚款区间 · 「50元以上500元以下罚款」
-/
def fine_ff8080816f21a161016f2777e30d0eae := inBand 5000 50000
theorem rule_ff8080816f21a161016f2777e30d0eae (fen : Nat) :
    fine_ff8080816f21a161016f2777e30d0eae fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff8080816f21a161016f2777e30d0eae 4999, fine_ff8080816f21a161016f2777e30d0eae 5000, fine_ff8080816f21a161016f2777e30d0eae 50000, fine_ff8080816f21a161016f2777e30d0eae 50001) =
    (false, true, true, false) := by decide

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文
第二十四条　违反本条例规定，以侵占、损毁或者擅自移动、改变等方式干扰、破坏地下水资源监测设施、设备或者指使干扰、破坏地下水资源监测设施、设备的，由水行政主管部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff808181a1440cda01a1809ff3281610 := inBand 2000000 20000000
theorem rule_ff808181a1440cda01a1809ff3281610 (fen : Nat) :
    fine_ff808181a1440cda01a1809ff3281610 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181a1440cda01a1809ff3281610 1999999, fine_ff808181a1440cda01a1809ff3281610 2000000, fine_ff808181a1440cda01a1809ff3281610 20000000, fine_ff808181a1440cda01a1809ff3281610 20000001) =
    (false, true, true, false) := by decide

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文
第三十五条　违反本条例规定，破坏、涂改或者擅自移动保护区界标的，由市人民政府城乡管理部门责令改正，并处二百元以上五百元以下罚款；造成损失的，赔偿损失。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081817dc68c03017dc758b63f0405 := inBand 20000 50000
theorem rule_ff8081817dc68c03017dc758b63f0405 (fen : Nat) :
    fine_ff8081817dc68c03017dc758b63f0405 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081817dc68c03017dc758b63f0405 19999, fine_ff8081817dc68c03017dc758b63f0405 20000, fine_ff8081817dc68c03017dc758b63f0405 50000, fine_ff8081817dc68c03017dc758b63f0405 50001) =
    (false, true, true, false) := by decide

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文
第三十五条　违反本办法规定，储油储气库、加油加气站未按照国家有关规定安装并正常使用油气回收装置的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff808181a144173201a1809edb304e61 := inBand 2000000 20000000
theorem rule_ff808181a144173201a1809edb304e61 (fen : Nat) :
    fine_ff808181a144173201a1809edb304e61 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181a144173201a1809edb304e61 1999999, fine_ff808181a144173201a1809edb304e61 2000000, fine_ff808181a144173201a1809edb304e61 20000000, fine_ff808181a144173201a1809edb304e61 20000001) =
    (false, true, true, false) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文
第四十一条　违反本条例第十二条规定的，由市、县（市、区）人民政府林业主管部门责令停止违法行为，给予警告，并处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_4028abcc6127779301612877c89235bc := inBand 5000000 10000000
theorem rule_4028abcc6127779301612877c89235bc (fen : Nat) :
    fine_4028abcc6127779301612877c89235bc fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612877c89235bc 4999999, fine_4028abcc6127779301612877c89235bc 5000000, fine_4028abcc6127779301612877c89235bc 10000000, fine_4028abcc6127779301612877c89235bc 10000001) =
    (false, true, true, false) := by decide

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文
第二十五条　违反本办法，有下列行为之一的，由市殡葬管理机构对责任人处以1000元以上2000元以下的罚款：
（一）为土葬区以外人员提供棺木、车辆及其他方便的；
（二）未经民政部门批准使用其他车辆运送尸体的；
（三）无《运尸火化证》将尸体运出医院的；
（四）办理丧事中进行封建迷信活动和使用丧葬迷信用品的；
（五）信教群众举行丧事宗教仪式未在政府批准的宗教活动场所之内举行的。
罚款区间 · 「1000元以上2000元以下的罚款」
-/
def fine_4028abcc612777930161287169112f7d := inBand 100000 200000
theorem rule_4028abcc612777930161287169112f7d (fen : Nat) :
    fine_4028abcc612777930161287169112f7d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_4028abcc612777930161287169112f7d 99999, fine_4028abcc612777930161287169112f7d 100000, fine_4028abcc612777930161287169112f7d 200000, fine_4028abcc612777930161287169112f7d 200001) =
    (false, true, true, false) := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文
第二十二条　申请人对法律援助机构作出的不予受理决定有异议的，可以在接到通知书之日起七个工作日内向主管该法律援助机构的司法行政部门提出复审。
司法行政部门应当自收到复审申请之日起五个工作日内进行审查，并将复审结果书面通知申请人。
期限余量 · 「自收到复审申请之日起五个工作日内」
-/
def left_4028abcc612777930161281c5ce35d83 := remaining .workday 5
theorem rule_4028abcc612777930161281c5ce35d83 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281c5ce35d83 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161281c5ce35d83 .workday 4, left_4028abcc612777930161281c5ce35d83 .workday 5, left_4028abcc612777930161281c5ce35d83 .workday 6, left_4028abcc612777930161281c5ce35d83 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第十六条　大型集贸市场、商品集散地的经营管理机构应当自流动人口入驻之日起七个工作日内，将流动人口的基本情况报告所在地公安派出所。
期限余量 · 「自流动人口入驻之日起七个工作日内」
-/
def left_ff808181844232f701852d664cbc7221 := remaining .workday 7
theorem rule_ff808181844232f701852d664cbc7221 (used : Nat) :
    (∃ r : Int, left_ff808181844232f701852d664cbc7221 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181844232f701852d664cbc7221 .workday 6, left_ff808181844232f701852d664cbc7221 .workday 7, left_ff808181844232f701852d664cbc7221 .workday 8, left_ff808181844232f701852d664cbc7221 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文
第二十二条　业主委员会委员有下列情形之一的，其委员资格自行终止：
（一）因房屋转让等原因不再是业主的；
（二）因疾病等原因丧失履行职责能力的；
（三）任职期间被依法追究刑事责任的；
（四）本人以书面形式向业主大会或者业主委员会提出辞职的；
（五）连续三次无故缺席业主委员会会议的；
（六）业主大会议事规则约定的其他情形。
业主委员会委员应当自委员资格终止之日起三日内，将其保管的财务凭证、印章以及其他属于业主大会所有的财物移交业主委员会。
期限余量 · 「自委员资格终止之日起三日内」
-/
def left_ff80818199e72aa4019a56bc5b092f57 := remaining .day 3
theorem rule_ff80818199e72aa4019a56bc5b092f57 (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a56bc5b092f57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818199e72aa4019a56bc5b092f57 .day 2, left_ff80818199e72aa4019a56bc5b092f57 .day 3, left_ff80818199e72aa4019a56bc5b092f57 .day 4, left_ff80818199e72aa4019a56bc5b092f57 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文
第四十五条　违反本条例规定，临床用血的包装、储存、运输，不符合国家规定的卫生标准和要求的，由市、县（市、区）卫生行政部门责令改正，给予警告，可以并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc612777930161281c31d05d52 := inBand 100000 1000000
theorem rule_4028abcc612777930161281c31d05d52 (fen : Nat) :
    fine_4028abcc612777930161281c31d05d52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161281c31d05d52 99999, fine_4028abcc612777930161281c31d05d52 100000, fine_4028abcc612777930161281c31d05d52 1000000, fine_4028abcc612777930161281c31d05d52 1000001) =
    (false, true, true, false) := by decide

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文
第四十三条　违反本条例规定，生活垃圾处置单位有下列情形之一的，由市容环境卫生管理机构责令限期改正，逾期不改正的，予以处罚：
（一）未按照处置规范对已分类的生活垃圾进行分类处置的，处三万元以上五万元以下罚款；
（二）未制定应急预案的，处五千元以上三万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff808181a1440bbc01a180a1649e1560 := inBand 3000000 5000000
theorem rule_ff808181a1440bbc01a180a1649e1560 (fen : Nat) :
    fine_ff808181a1440bbc01a180a1649e1560 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff808181a1440bbc01a180a1649e1560 2999999, fine_ff808181a1440bbc01a180a1649e1560 3000000, fine_ff808181a1440bbc01a180a1649e1560 5000000, fine_ff808181a1440bbc01a180a1649e1560 5000001) =
    (false, true, true, false) := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文
第十五条　电动自行车车辆所有人应当自车辆购置之日起三十日内，向居住地所在辖区公安机关交通管理部门申请办理登记上牌手续，并提交以下证明、凭证：
（一）车辆所有人身份证明；\
（二）购车发票或者车辆其他合法来源证明；\
（三）车辆出厂合格证明。\
公安机关交通管理部门应当查验办理登记的电动自行车，审查提交的证明、凭证；对符合规定条件的，当场予以登记并发放号牌、行驶证；不符合规定条件的，不予登记并说明理由；对提交的证明、凭证不齐全的，应当一次性告知需要补充的材料。
期限余量 · 「自行车车辆所有人应当自车辆购置之日起三十日内」
-/
def left_4028abcc612777930161282ac8256dbb := remaining .day 30
theorem rule_4028abcc612777930161282ac8256dbb (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282ac8256dbb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282ac8256dbb .day 29, left_4028abcc612777930161282ac8256dbb .day 30, left_4028abcc612777930161282ac8256dbb .day 31, left_4028abcc612777930161282ac8256dbb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文
第六条　违反本规定有下列行为之一的，由公安机关给予处罚：
（一）单位燃放烟花爆竹或者进行大型焰火燃放活动的，责令停止燃放，处一万元以上五万元以下罚款，并对直接责任人、批准人，分别处五百元以上一千五百元以下罚款；
（二）个人燃放烟花爆竹的，责令停止燃放，处二百元以上五百元以下罚款。
构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016128715a842f6e := inBand 1000000 5000000
theorem rule_4028abcc61277793016128715a842f6e (fen : Nat) :
    fine_4028abcc61277793016128715a842f6e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128715a842f6e 999999, fine_4028abcc61277793016128715a842f6e 1000000, fine_4028abcc61277793016128715a842f6e 5000000, fine_4028abcc61277793016128715a842f6e 5000001) =
    (false, true, true, false) := by decide

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文
第四十三条　公民、法人或者其他组织有权对绿色转型活动进行监督。对违反本条例规定的单位和个人可以向绿色转型工作机构或者有关部门投诉、举报。接到投诉、举报的单位应当在十五个工作日内将处理结果告知投诉人或者举报人。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc612777930161281aaeae5bb3 := remaining .workday 15
theorem rule_4028abcc612777930161281aaeae5bb3 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281aaeae5bb3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc612777930161281aaeae5bb3 .workday 14, left_4028abcc612777930161281aaeae5bb3 .workday 15, left_4028abcc612777930161281aaeae5bb3 .workday 16, left_4028abcc612777930161281aaeae5bb3 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文
第四十五条　违反本条例第十六条规定，承担健康体检的机构未按照规定的项目进行健康体检，出具健康证明的，由卫生计生行政部门给予警告；造成危害后果的，可并处500元以上1000元以下的罚款；对负有直接责任的人员依法给予行政处分。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def fine_ff8080816f21a161016f276c58f70e60 := inBand 50000 100000
theorem rule_ff8080816f21a161016f276c58f70e60 (fen : Nat) :
    fine_ff8080816f21a161016f276c58f70e60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8080816f21a161016f276c58f70e60 49999, fine_ff8080816f21a161016f276c58f70e60 50000, fine_ff8080816f21a161016f276c58f70e60 100000, fine_ff8080816f21a161016f276c58f70e60 100001) =
    (false, true, true, false) := by decide

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文
第十条　项目建设单位应当遵守下列规定：
（一）在工程发布招标公告之前，将编制好的工程施工图预算或者招标控制价及相关资料报送评审机构审核；
（二）在项目竣工三个月内将竣工图、财务决算等相关资料报送评审机构；
（三）对评审机构送达的评审初步结论，自收到之日起十个工作日内签署意见，并由单位负责人签字、加盖公章，逾期不签署意见的，视为同意；
（四）在竣工财务决算未经批复之前，原机构不得撤消，项目负责人及财务主管人员不得调离；
（五）配合评审机构做好核实取证工作；
（六）对所提供项目资料的真实性、完整性负责。
期限余量 · 「自收到之日起十个工作日内」
-/
def left_4028abcc612777930161281712cf57ab := remaining .workday 10
theorem rule_4028abcc612777930161281712cf57ab (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281712cf57ab .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161281712cf57ab .workday 9, left_4028abcc612777930161281712cf57ab .workday 10, left_4028abcc612777930161281712cf57ab .workday 11, left_4028abcc612777930161281712cf57ab .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第六十八条　机动车驾驶人有下列行为之一的，由公安机关交通管理部门处一百元以上两百元以下罚款：
（一）未按规定使用远光灯的；\
（二）未按规定减速、让行的；
（三）在限制区域或者限行时间内上道路行驶的；
（四）载运危险物品的机动车牵引故障机动车的；
（五）使用变形、残缺、褪色以及字迹模糊的号牌，影响辨认的；
（六）在机动车号牌上安装、喷涂、粘贴反光材料的；
（七）在城市快速路停车上下乘客、装卸货物的；
（八）机动车未按规定停放或者超出规定时限停放的。
（九）加装、改装不符合国家标准的外部照明装置的；
（十）法律法规规定的其他情形。
罚款区间 · 「一百元以上两百元以下罚款」
-/
def fine_ff80808172b5f6e301730d8a7a702817 := inBand 10000 20000
theorem rule_ff80808172b5f6e301730d8a7a702817 (fen : Nat) :
    fine_ff80808172b5f6e301730d8a7a702817 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff80808172b5f6e301730d8a7a702817 9999, fine_ff80808172b5f6e301730d8a7a702817 10000, fine_ff80808172b5f6e301730d8a7a702817 20000, fine_ff80808172b5f6e301730d8a7a702817 20001) =
    (false, true, true, false) := by decide

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文
第二十六条　违反本条例规定，有下列行为之一的，由市、县（市、区）气象主管机构或者其他有关部门按照权限责令限期改正，给予警告，可以并处以一千元以上三千元以下罚款；给他人造成损失的，依法承担赔偿责任：
（一）应当安装防雷装置而拒不安装的；
（二）已有防雷装置，拒绝进行检测或者经检测不合格又拒不整改的。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8081819223a8170192273de04209ef := inBand 100000 300000
theorem rule_ff8081819223a8170192273de04209ef (fen : Nat) :
    fine_ff8081819223a8170192273de04209ef fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819223a8170192273de04209ef 99999, fine_ff8081819223a8170192273de04209ef 100000, fine_ff8081819223a8170192273de04209ef 300000, fine_ff8081819223a8170192273de04209ef 300001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
