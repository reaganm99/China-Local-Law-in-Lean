import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文
第四十七条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_b5d95046d618_47 := reached 20251001
theorem rule_b5d95046d618_47 (d : Nat) (h : check_b5d95046d618_47 d) (later : Nat) (le : d ≤ later) :
    check_b5d95046d618_47 later := reached_later h le
example : ¬ check_b5d95046d618_47 20250930 ∧ check_b5d95046d618_47 20251001 := by
  unfold check_b5d95046d618_47 reached
  decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第三十九条　供热企业接到用户报修或投诉后，应当按照下列规定处理：
（一）对涉及供热设施漏气、漏水的报修，应当在接到报修后一小时内到达现场处理，并及时修复；
（二）对涉及供热温度等有关供热质量的投诉，采暖供热期开始后十日内，应当在接到投诉后五小时内到达现场处理；采暖供热期的其他时间，应当在接到投诉后二小时内到达现场处理。
日数余量 · 「十日内」
-/
def check_4e48627bf47d_39 := remaining .day 10
theorem rule_4e48627bf47d_39 (used : Nat) :
    (∃ r : Int, check_4e48627bf47d_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4e48627bf47d_39 .day 9, check_4e48627bf47d_39 .day 10, check_4e48627bf47d_39 .day 11, check_4e48627bf47d_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第四十一条　因供热企业原因导致室内温度不达标的，供热企业应当采取措施，保证供热温度达到规定标准，并按照下列规定向用户退还自用户申请测温之日起至温度达标期间的热费：
（一）室内温度在十六摄氏度以上、十八摄氏度以下（不含十八摄氏度）的，按日退还用户日标准热费的百分之三十；
（二）室内温度在十四摄氏度以上、十六摄氏度以下（不含十六摄氏度）的，按日退还用户日标准热费的百分之五十；
（三）室内温度在十四摄氏度以下（不含十四摄氏度）的，按日退还用户日标准热费的百分之百。
连续停止供热二十四小时以上的，供热企业应当依据停供时间按日退还相应热费。
因供热企业供热温度、供热时间不达标等原因需退还用户热费的，供热企业应当在当年采暖供热期结束后六十日内退款到户。
供用热合同另有约定的，从其约定。
日数余量 · 「六十日内」
-/
def check_4e48627bf47d_41 := remaining .day 60
theorem rule_4e48627bf47d_41 (used : Nat) :
    (∃ r : Int, check_4e48627bf47d_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4e48627bf47d_41 .day 59, check_4e48627bf47d_41 .day 60, check_4e48627bf47d_41 .day 61, check_4e48627bf47d_41 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第四十四条　违反本条例第二十三条规定，供热企业延迟或者提前结束供热的，由供热主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4e48627bf47d_44 := inBand 1000000 5000000
theorem rule_4e48627bf47d_44 (fen : Nat) :
    check_4e48627bf47d_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4e48627bf47d_44 999999, check_4e48627bf47d_44 1000000, check_4e48627bf47d_44 5000000, check_4e48627bf47d_44 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第四十五条　违反本条例第二十七条、第二十八条规定，供热企业擅自中断或者停止供热、停业的，由供热主管部门给予警告，责令限期改正，处十万元以上五十万元以下罚款；情节严重的，吊销供热经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_4e48627bf47d_45 := inBand 10000000 50000000
theorem rule_4e48627bf47d_45 (fen : Nat) :
    check_4e48627bf47d_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4e48627bf47d_45 9999999, check_4e48627bf47d_45 10000000, check_4e48627bf47d_45 50000000, check_4e48627bf47d_45 50000001) =
    (false, true, true, false) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第四十六条　违反本条例第二十九条规定，用户有妨碍供热设施正常运行行为的，由供热主管部门责令限期改正，逾期不改正的，对单位用户可以处一万元以上五万元以下的罚款，对个人用户可以处二百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_4e48627bf47d_46 := inBand 1000000 5000000
theorem rule_4e48627bf47d_46 (fen : Nat) :
    check_4e48627bf47d_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4e48627bf47d_46 999999, check_4e48627bf47d_46 1000000, check_4e48627bf47d_46 5000000, check_4e48627bf47d_46 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第四十九条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_4e48627bf47d_49 := reached 20251101
theorem rule_4e48627bf47d_49 (d : Nat) (h : check_4e48627bf47d_49 d) (later : Nat) (le : d ≤ later) :
    check_4e48627bf47d_49 later := reached_later h le
example : ¬ check_4e48627bf47d_49 20251031 ∧ check_4e48627bf47d_49 20251101 := by
  unfold check_4e48627bf47d_49 reached
  decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第十四条　重点管理区内个人养犬的，养犬人应当为完全民事行为能力人。
养犬人应当自取得犬只狂犬病免疫证后五日内，携带犬只到公安机关指定的犬只信息登记场所办理犬只信息登记，并提交下列材料：
（一）居民身份证、户口本或者居住证；
（二）房屋产权证明或者房屋租赁证明；
（三）狂犬病免疫证。
公安机关在办理犬只信息登记时，应当采集犬只的品种、出生时间、主要体貌特征等信息。
日数余量 · 「五日内」
-/
def check_9ff6b7dfdd39_14 := remaining .day 5
theorem rule_9ff6b7dfdd39_14 (used : Nat) :
    (∃ r : Int, check_9ff6b7dfdd39_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9ff6b7dfdd39_14 .day 4, check_9ff6b7dfdd39_14 .day 5, check_9ff6b7dfdd39_14 .day 6, check_9ff6b7dfdd39_14 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第十五条　重点管理区内单位养犬的，应当自取得犬只狂犬病免疫证后五日内，到公安机关指定的犬只信息登记场所办理犬只信息登记，并提交下列材料：
（一）单位主体资格证明、法定代表人或者单位负责人身份证明；
（二）犬只近期全身正面彩色照片、品种、数量清单；
（三）犬笼、犬舍和围墙等圈养或者拴养设施的证明材料；
（四）看管犬只专门人员的身份证明；
（五）养犬安全管理制度；
（六）狂犬病免疫证。
日数余量 · 「五日内」
-/
def check_9ff6b7dfdd39_15 := remaining .day 5
theorem rule_9ff6b7dfdd39_15 (used : Nat) :
    (∃ r : Int, check_9ff6b7dfdd39_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_9ff6b7dfdd39_15 .day 4, check_9ff6b7dfdd39_15 .day 5, check_9ff6b7dfdd39_15 .day 6, check_9ff6b7dfdd39_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第十六条　公安机关收到养犬人提交的信息登记材料，应当在三日内审查完毕。符合条件的，公安机关应当登记并发放犬只信息登记证、犬只标识牌；不符合条件的，不予登记，说明理由，并告知申请人十日内将犬只妥善处置或者送到犬只收容救助场所。
犬只信息登记证、犬只标识牌、电子芯片毁损或者灭失的，养犬人应当及时申请补发或者重新植入。
市、县（市、区）公安机关应当会同农业农村部门设立联合办公场所，实施犬只狂犬病免疫、办理犬只信息登记。
日数余量 · 「三日内」
-/
def check_9ff6b7dfdd39_16 := remaining .day 3
theorem rule_9ff6b7dfdd39_16 (used : Nat) :
    (∃ r : Int, check_9ff6b7dfdd39_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9ff6b7dfdd39_16 .day 2, check_9ff6b7dfdd39_16 .day 3, check_9ff6b7dfdd39_16 .day 4, check_9ff6b7dfdd39_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第十八条　重点管理区内养犬有下列情形之一的，养犬人应当持犬只信息登记证办理变更、注销手续:
（一）饲养的犬只转让他人的，出让人和受让人应当自转让之日起三十日内共同办理变更手续；
（二）养犬人地址、联系方式等信息变更的，应当及时办理变更手续；
（三）放弃犬只饲养的，应当将犬只妥善处置或者送交收容救助场所，并办理变更或者注销手续；
（四）饲养的犬只死亡的，应当自犬只死亡之日起三十日内办理注销手续。
日数余量 · 「自转让之日起三十日内」
-/
def check_9ff6b7dfdd39_18 := remaining .day 30
theorem rule_9ff6b7dfdd39_18 (used : Nat) :
    (∃ r : Int, check_9ff6b7dfdd39_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9ff6b7dfdd39_18 .day 29, check_9ff6b7dfdd39_18 .day 30, check_9ff6b7dfdd39_18 .day 31, check_9ff6b7dfdd39_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第二十九条　市、县（市、区）公安机关应当设立犬只收容救助场所。犬只收容救助场所可以通过购买服务方式委托第三方设立。犬只收容救助场所收容救助下列犬只:
（一）流浪犬只；
（二）走失犬只；
（三）送交的犬只；
（四）违反本条例规定被没收的犬只。
犬只收容救助场所应当对收容救助的犬只建立信息档案。对有登记信息的走失犬只，应当自被收容之日起三日内通知养犬人认领；无法通知或者未登记的，应当在三日内发布招领公告。招领公告应当载明犬只认领期限、地点。养犬人领回犬只的，应当承担犬只在收容救助场所期间产生的费用。
日数余量 · 「自被收容之日起三日内」
-/
def check_9ff6b7dfdd39_29 := remaining .day 3
theorem rule_9ff6b7dfdd39_29 (used : Nat) :
    (∃ r : Int, check_9ff6b7dfdd39_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_9ff6b7dfdd39_29 .day 2, check_9ff6b7dfdd39_29 .day 3, check_9ff6b7dfdd39_29 .day 4, check_9ff6b7dfdd39_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第三十一条　收容救助的下列健康犬只，可以由符合养犬条件的个人或者单位领养:
（一）流浪犬只；
（二）送交的犬只；
（三）违反本条例规定被没收的犬只；
（四）超过期限无人认领的走失犬只。
收容救助的流浪犬只、送交的犬只、没收的犬只自被收容之日起六十日内无人领养的，或者超过期限无人认领的走失犬只自期满之日起三十日内无人领养的，由犬只收容救助场所依法予以处理。
日数余量 · 「自被收容之日起六十日内」
-/
def check_9ff6b7dfdd39_31 := remaining .day 60
theorem rule_9ff6b7dfdd39_31 (used : Nat) :
    (∃ r : Int, check_9ff6b7dfdd39_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_9ff6b7dfdd39_31 .day 59, check_9ff6b7dfdd39_31 .day 60, check_9ff6b7dfdd39_31 .day 61, check_9ff6b7dfdd39_31 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第三十八条　违反本条例规定，有下列行为之一的，由公安机关予以处罚:
（一）不按规定办理犬只信息登记的，责令限期补办，逾期仍不登记的，对个人处二百元以上一千元以下罚款，对单位处一千元以上二千元以下罚款，可以并处没收犬只；
（二）不按规定签注、变更、注销、补办犬只信息登记证或者未按规定补办犬只标识牌的，责令改正；拒不改正的，对个人处二百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款；
（三）违反规定在重点管理区内饲养烈性犬和大型犬只的，没收犬只，并对个人每只处五百元以上二千元以下罚款，对单位每只处二千元以上五千元以下罚款；
（四）饲养犬只超过限养数量的，责令改正；拒不改正的，没收超养犬只，每超养一只并处二百元以上五百元以下罚款；
（五）重点管理区内单位饲养犬只未圈养或者拴养的，责令改正，每只处五百元罚款；一般管理区内饲养烈性犬、大型犬未圈养或者拴养的，责令改正，每只处二百元罚款；
（六）虐待、遗弃犬只的，责令改正，并处二百元以上五百元以下罚款；
（七）饲养犬只干扰他人正常生活的，给予警告，责令改正；拒不改正的，处二百元以上五百元以下罚款；
（八）放任犬只恐吓他人的，处二百元以上五百元以下罚款；
（九）放任犬只伤害他人，构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定予以处罚；
（十）驱使犬只伤害他人的，依照《中华人民共和国治安管理处罚法》的规定予以处罚；
（十一）组织、参与利用犬只进行赌博性质活动，构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定予以处罚；
（十二）伪造、变造或买卖养犬管理相关证件的，依照《中华人民共和国治安管理处罚法》的规定予以处罚。
有前款第（九）至第（十二）项行为，构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_9ff6b7dfdd39_38 := inBand 20000 100000
theorem rule_9ff6b7dfdd39_38 (fen : Nat) :
    check_9ff6b7dfdd39_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9ff6b7dfdd39_38 19999, check_9ff6b7dfdd39_38 20000, check_9ff6b7dfdd39_38 100000, check_9ff6b7dfdd39_38 100001) =
    (false, true, true, false) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第三十九条　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚:
（一）占用住宅小区的绿地、楼道、房顶等公用区域饲养犬只的，给予警告，责令改正；拒不改正的，每只处二百元以上五百元以下罚款；
（二）放任犬只自行出户的，处二百元罚款；
（三）携带犬只进入犬只禁入区域的，责令改正；拒不改正的，每只处二百元罚款；
（四）在重点管理区违反即时清理犬只粪便等携带犬只出户规定的，责令改正；拒不改正的，处二十元以上二百元以下罚款；
（五）运送犬只途经重点管理区未装入犬笼的，责令改正；拒不改正的，处五百元以下罚款；
（六）在住宅小区或者占用桥梁、公园、广场等公共场所从事犬只经营活动的，责令改正，处五百元以上二千元以下罚款。占用道路从事犬只经营活动的，依照有关法律法规关于占道经营的规定予以处罚。
城市管理部门在查处前款规定的违法行为时，需要公安、农业农村、市场监管等行政管理部门配合的，有关部门应当予以配合。需要捕捉犬只的，移交公安机关实施。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9ff6b7dfdd39_39 := inBand 20000 50000
theorem rule_9ff6b7dfdd39_39 (fen : Nat) :
    check_9ff6b7dfdd39_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9ff6b7dfdd39_39 19999, check_9ff6b7dfdd39_39 20000, check_9ff6b7dfdd39_39 50000, check_9ff6b7dfdd39_39 50001) =
    (false, true, true, false) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第四十八条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_9ff6b7dfdd39_48 := reached 20200901
theorem rule_9ff6b7dfdd39_48 (d : Nat) (h : check_9ff6b7dfdd39_48 d) (later : Nat) (le : d ≤ later) :
    check_9ff6b7dfdd39_48 later := reached_later h le
example : ¬ check_9ff6b7dfdd39_48 20200831 ∧ check_9ff6b7dfdd39_48 20200901 := by
  unfold check_9ff6b7dfdd39_48 reached
  decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文
第五十五条　公布地方性法规的常务委员会公告应当载明该地方性法规的制定机关、通过日期、批准机关、批准日期和施行日期。
地方性法规应当自批准之日起十日内，与常务委员会公告一起在《聊城日报》、市人民代表大会网站上全文刊登，并及时在《聊城市人民代表大会常务委员会公报》上全文刊登。
在常务委员会公报上刊登的地方性法规文本为标准文本。
日数余量 · 「自批准之日起十日内」
-/
def check_8cc1596624e5_55 := remaining .day 10
theorem rule_8cc1596624e5_55 (used : Nat) :
    (∃ r : Int, check_8cc1596624e5_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8cc1596624e5_55 .day 9, check_8cc1596624e5_55 .day 10, check_8cc1596624e5_55 .day 11, check_8cc1596624e5_55 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文
第六十二条　市人民政府制定的规章，应当在公布后的三十日内，报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_8cc1596624e5_62 := remaining .day 30
theorem rule_8cc1596624e5_62 (used : Nat) :
    (∃ r : Int, check_8cc1596624e5_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8cc1596624e5_62 .day 29, check_8cc1596624e5_62 .day 30, check_8cc1596624e5_62 .day 31, check_8cc1596624e5_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文
第五条　经营者发行预付卡，应当真实、全面、准确地向消费者介绍预付卡购买、使用相关信息，不得作虚假或者引人误解的宣传。
经营者有下列情形之一的，不得发行预付卡或者为消费者办理续卡：
（一）按照国家和省信用管理有关法律法规规定，被列为失信被执行人或者有其他严重失信行为，且信用尚未修复的；
（二）按照国家和省信用管理有关法律法规规定，经营者法定代表人、主要负责人被列为失信被执行人，且信用尚未修复的；
（三）按照国家相关规定，被列入经营异常名录的；
（四）申请注销或者正在办理注销手续的；
（五）因非法吸收公众存款或者集资诈骗受到刑事追究的；
（六）法律、法规规定的其他情形。
任一情形 · 「经营者有下列情形之一的，不得发行预付卡或者为消费者办理续卡：」
-/
def check_e7de2534f5a9_5 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e7de2534f5a9_5 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e7de2534f5a9_5 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e7de2534f5a9_5, and_assoc]
example : (check_e7de2534f5a9_5 false false false false false false, check_e7de2534f5a9_5 false false false false false true, check_e7de2534f5a9_5 true false false false false false) =
    (false, true, true) := by decide

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文
第十二条　消费者购买预付卡不满七日，并且尚未兑付商品或者服务，根据法律、法规的规定或者合同约定，要求经营者退卡的，经营者应当在五日内一次性全额退回预收款；消费者因购买预付卡获得的赠品或者受赠的服务，应当退回或者支付合理的价款。
日数余量 · 「五日内」
-/
def check_e7de2534f5a9_12 := remaining .day 5
theorem rule_e7de2534f5a9_12 (used : Nat) :
    (∃ r : Int, check_e7de2534f5a9_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e7de2534f5a9_12 .day 4, check_e7de2534f5a9_12 .day 5, check_e7de2534f5a9_12 .day 6, check_e7de2534f5a9_12 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文
第十三条　本市建立预付卡风险警示制度。行业主管部门应当对有下列风险情形之一的经营者实施风险警示：
（一）未按照本条例规定在经营场所显著位置公示相应内容的；
（二）发行预付卡拒不向消费者出具凭据的；
（三）预收资金存管不符合要求的；
（四）未依法在协同服务平台录入信息的；
（五）未按照规定或者约定提供商品或者服务的；
（六）出现本条例第五条第二款所列不得发行预付卡或者为消费者办理续卡情形之一的；
（七）违反本条例第十一条、第十二条规定，无理拒绝或者故意拖延退回预付卡余额、预收款的；
（八）法律、法规规定的其他风险情形。
风险警示情形消失的，行业主管部门应当在五个工作日内解除对经营者的风险警示。
实施、解除风险警示的信息应当在协同服务平台向消费者公示。
工作日数余量 · 「五个工作日内」
-/
def check_e7de2534f5a9_13 := remaining .workday 5
theorem rule_e7de2534f5a9_13 (used : Nat) :
    (∃ r : Int, check_e7de2534f5a9_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e7de2534f5a9_13 .workday 4, check_e7de2534f5a9_13 .workday 5, check_e7de2534f5a9_13 .workday 6, check_e7de2534f5a9_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文
第十五条　经营者违反本条例第五条第二款规定，发行预付卡或者为消费者办理续卡的，责令停止发行预付卡或者办理续卡，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e7de2534f5a9_15 := inBand 1000000 3000000
theorem rule_e7de2534f5a9_15 (fen : Nat) :
    check_e7de2534f5a9_15 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e7de2534f5a9_15 999999, check_e7de2534f5a9_15 1000000, check_e7de2534f5a9_15 3000000, check_e7de2534f5a9_15 3000001) =
    (false, true, true, false) := by decide

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文
第十六条　经营者有下列情形之一的，责令限期改正；逾期不改正的，处一千元以上五千元以下罚款：
（一）违反本条例第六条规定，未在经营场所显著位置公示规定内容的；
（二）违反本条例第十条第二款、第四款规定，延迟录入信息或者录入虚假信息的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_e7de2534f5a9_16 := inBand 100000 500000
theorem rule_e7de2534f5a9_16 (fen : Nat) :
    check_e7de2534f5a9_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e7de2534f5a9_16 99999, check_e7de2534f5a9_16 100000, check_e7de2534f5a9_16 500000, check_e7de2534f5a9_16 500001) =
    (false, true, true, false) := by decide

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文
第二十一条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_e7de2534f5a9_21 := reached 20230501
theorem rule_e7de2534f5a9_21 (d : Nat) (h : check_e7de2534f5a9_21 d) (later : Nat) (le : d ≤ later) :
    check_e7de2534f5a9_21 later := reached_later h le
example : ¬ check_e7de2534f5a9_21 20230430 ∧ check_e7de2534f5a9_21 20230501 := by
  unfold check_e7de2534f5a9_21 reached
  decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第十三条　设立市（县）历史文化名村。
申报市（县）历史文化名村，应当具备下列条件：
（一）存有一定数量的文物、历史建筑、传统风貌建筑、非物质文化遗产，或者与重要历史事件、历史名人产生过关联；
（二）传统风貌建筑相对集中，基本反映本地区建筑的文化特色、民族特色；
（三）基本保留着传统格局和历史风貌。
全部条件 · 「申报市（县）历史文化名村，应当具备下列条件：」
-/
def check_3fcc33cad437_13 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_3fcc33cad437_13 (x1 x2 x3 : Bool) :
    check_3fcc33cad437_13 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_3fcc33cad437_13, and_assoc]
example : (check_3fcc33cad437_13 true true true, check_3fcc33cad437_13 true true false, check_3fcc33cad437_13 false true true) =
    (true, false, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第二十二条　建立预保护制度。
开展历史文化名城、名镇、名村保护对象普查，对具有保护价值的村庄、建筑群、建筑物、构筑物等，经专家论证需要采取预保护措施的，自专家论证结论作出之日起十个工作日内，由县（市、区）住房城乡建设主管部门作出预保护决定并送达相关权利人。
任何单位和个人发现具有保护价值的村庄、建筑群、建筑物、构筑物等，可以向所在地县（市、区）住房城乡建设主管部门或者文物主管部门报告。有关部门接到报告后，应当立即进行初步核实，通知当地乡镇人民政府、街道办事处采取临时保护措施，告知相关权利人，并按照前款规定组织专家论证是否需要采取预保护措施。
工作日数余量 · 「自专家论证结论作出之日起十个工作日内」
-/
def check_3fcc33cad437_22 := remaining .workday 10
theorem rule_3fcc33cad437_22 (used : Nat) :
    (∃ r : Int, check_3fcc33cad437_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_3fcc33cad437_22 .workday 9, check_3fcc33cad437_22 .workday 10, check_3fcc33cad437_22 .workday 11, check_3fcc33cad437_22 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第二十三条　任何单位和个人不得损坏预保护对象。
预保护决定作出后，所在地乡镇人民政府、街道办事处应当在当地村民委员会、居民委员会公示公告栏或者其他显著位置予以公告，并按照预保护决定采取预保护措施，派员开展日常巡查和保护。
预保护决定作出之日起三十日内，所在地人民政府或者有关部门应当依法对预保护对象启动申报程序。自预保护决定作出之日起一年内，预保护对象未被纳入保护名录的，预保护措施自行解除。
日数余量 · 「三十日内」
-/
def check_3fcc33cad437_23 := remaining .day 30
theorem rule_3fcc33cad437_23 (used : Nat) :
    (∃ r : Int, check_3fcc33cad437_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3fcc33cad437_23 .day 29, check_3fcc33cad437_23 .day 30, check_3fcc33cad437_23 .day 31, check_3fcc33cad437_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第四十七条　历史建筑、传统风貌建筑保护范围内禁止下列行为：
（一）在建筑上刻划、涂污；
（二）堆放易燃、易爆或者腐蚀性的物品，影响建筑安全；
（三）擅自迁移、拆除历史建筑、传统风貌建筑；
（四）擅自拆改传统风貌建筑内部或者外部结构，破坏传统风貌建筑原造型和风貌；
（五）设置破坏或者影响建筑风貌的广告、标牌、招贴；
（六）其他损坏建筑或者违反保护图则的行为。
禁止行为 · 「历史建筑、传统风貌建筑保护范围内禁止下列行为：」
-/
def check_3fcc33cad437_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3fcc33cad437_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3fcc33cad437_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3fcc33cad437_47, and_assoc]
example : (check_3fcc33cad437_47 false false false false false false, check_3fcc33cad437_47 false false false false false true, check_3fcc33cad437_47 true false false false false false) =
    (false, true, true) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十条　违反本条例第三十八条规定，在保护范围内从事禁止性活动的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状也不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下罚款，对个人并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_3fcc33cad437_60 := inBand 50000000 100000000
theorem rule_3fcc33cad437_60 (fen : Nat) :
    check_3fcc33cad437_60 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_3fcc33cad437_60 49999999, check_3fcc33cad437_60 50000000, check_3fcc33cad437_60 100000000, check_3fcc33cad437_60 100000001) =
    (false, true, true, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十一条　违反本条例规定，未经依法批准，有下列行为之一的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状也不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任：
（一）在历史文化名镇、历史文化街区和国家、省历史文化名村核心保护范围内，拆除历史建筑、传统风貌建筑以外的建筑物、构筑物或者其他设施的；
（二）对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的。
有关单位或者个人进行本条例第三十九条规定的活动，或者经批准进行本条第一款规定的活动，对传统格局、历史风貌或者历史建筑构成破坏性影响的，依照本条第一款规定予以处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3fcc33cad437_61 := inBand 5000000 10000000
theorem rule_3fcc33cad437_61 (fen : Nat) :
    check_3fcc33cad437_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3fcc33cad437_61 4999999, check_3fcc33cad437_61 5000000, check_3fcc33cad437_61 10000000, check_3fcc33cad437_61 10000001) =
    (false, true, true, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十二条　违反本条例规定，冒用历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落称号的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3fcc33cad437_62 := inBand 5000000 10000000
theorem rule_3fcc33cad437_62 (fen : Nat) :
    check_3fcc33cad437_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3fcc33cad437_62 4999999, check_3fcc33cad437_62 5000000, check_3fcc33cad437_62 10000000, check_3fcc33cad437_62 10000001) =
    (false, true, true, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十三条　违反本条例规定，在历史建筑、传统风貌建筑保护范围内堆放易燃、易爆或者腐蚀性的物品，影响建筑安全的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令改正，并处二千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3fcc33cad437_63 := inBand 200000 2000000
theorem rule_3fcc33cad437_63 (fen : Nat) :
    check_3fcc33cad437_63 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3fcc33cad437_63 199999, check_3fcc33cad437_63 200000, check_3fcc33cad437_63 2000000, check_3fcc33cad437_63 2000001) =
    (false, true, true, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十四条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑、传统风貌建筑的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状也不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_3fcc33cad437_64 := inBand 20000000 50000000
theorem rule_3fcc33cad437_64 (fen : Nat) :
    check_3fcc33cad437_64 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_3fcc33cad437_64 19999999, check_3fcc33cad437_64 20000000, check_3fcc33cad437_64 50000000, check_3fcc33cad437_64 50000001) =
    (false, true, true, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十五条　违反本条例规定，擅自拆改传统风貌建筑内部或者外部结构，破坏传统风貌建筑原造型和风貌的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状也不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二万元以上五万元以下罚款，对个人并处五千元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_3fcc33cad437_65 := inBand 2000000 5000000
theorem rule_3fcc33cad437_65 (fen : Nat) :
    check_3fcc33cad437_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_3fcc33cad437_65 1999999, check_3fcc33cad437_65 2000000, check_3fcc33cad437_65 5000000, check_3fcc33cad437_65 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十六条　违反本条例规定，在历史建筑、传统风貌建筑保护范围内设置破坏或者影响建筑风貌的广告、标牌、招贴的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令限期改正或者恢复原状；造成严重后果的，对单位并处五千元以上五万元以下罚款，对个人并处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3fcc33cad437_66 := inBand 500000 5000000
theorem rule_3fcc33cad437_66 (fen : Nat) :
    check_3fcc33cad437_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3fcc33cad437_66 499999, check_3fcc33cad437_66 500000, check_3fcc33cad437_66 5000000, check_3fcc33cad437_66 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十七条　违反本条例规定，擅自设置、移动、遮挡、涂改或者损毁历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落标志牌的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
违反本条例规定，擅自设置、移动、遮挡、涂改或者损毁历史建筑、传统风貌建筑保护标牌的，由市、县（市、区）住房城乡建设主管部门或者城市管理（综合行政执法）主管部门责令限期改正；逾期不改正的，对单位处二千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3fcc33cad437_67 := inBand 1000000 5000000
theorem rule_3fcc33cad437_67 (fen : Nat) :
    check_3fcc33cad437_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3fcc33cad437_67 999999, check_3fcc33cad437_67 1000000, check_3fcc33cad437_67 5000000, check_3fcc33cad437_67 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第六十九条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_3fcc33cad437_69 := reached 20201201
theorem rule_3fcc33cad437_69 (d : Nat) (h : check_3fcc33cad437_69 d) (later : Nat) (le : d ≤ later) :
    check_3fcc33cad437_69 later := reached_later h le
example : ¬ check_3fcc33cad437_69 20201130 ∧ check_3fcc33cad437_69 20201201 := by
  unfold check_3fcc33cad437_69 reached
  decide

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文
第七条　市、县（市、区）人民政府林业主管部门应当加强古树名木普查工作，建立古树名木保护名录。
古树名木按照下列规定实行分级保护、划定保护范围：
（一）名木和树龄五百年以上的古树，实行一级保护，由县（市、区）人民政府林业主管部门组织认定，经市人民政府林业主管部门报省人民政府古树名木主管部门审核，报省人民政府确认公布，其保护范围不小于树冠垂直投影外三米；
（二）树龄三百年以上不满五百年的古树，实行二级保护，由县（市、区）人民政府林业主管部门组织认定，经市人民政府林业主管部门审核，报市人民政府确认公布，其保护范围不小于树冠垂直投影外两米；
（三）树龄一百年以上不满三百年的古树，实行三级保护，由县（市、区）人民政府林业主管部门组织认定，报本级人民政府确认公布，其保护范围不小于树冠垂直投影外一米。
文物保护场所等特殊区域内的古树名木，其保护范围可以根据具体情况由县（市、区）人民政府林业主管部门组织专家论证后，另行划定。
对古树名木认定有异议的，可以依法向市人民政府林业主管部门申请复核。市人民政府林业主管部门收到复核申请后，应当在十五日内组织重新认定，并将重新认定结果通知异议人。
日数余量 · 「十五日内」
-/
def check_2933b2590f2b_7 := remaining .day 15
theorem rule_2933b2590f2b_7 (used : Nat) :
    (∃ r : Int, check_2933b2590f2b_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2933b2590f2b_7 .day 14, check_2933b2590f2b_7 .day 15, check_2933b2590f2b_7 .day 16, check_2933b2590f2b_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文
第二十一条　禁止下列损害古树名木及其生长环境的行为：
（一）砍伐；
（二）擅自迁移；
（三）非法买卖、运输；
（四）剥皮挖根、向古树名木灌注有毒有害物质；
（五）刻划、钉钉、攀爬、折枝，在古树名木上架设线缆，缠绕、悬挂物体，或者以树干作支撑物、紧挨树干堆压物品；
（六）在古树名木保护范围内新建扩建建筑物或者构筑物，敷设管线、挖坑取土、非通透性硬化地面，动用明火、排放烟气，倾倒污水垃圾，堆放或者倾倒易燃易爆、有毒有害物品；
（七）破坏古树名木的保护设施、保护标志；
（八）损害古树名木的其他行为。
禁止行为 · 「禁止下列损害古树名木及其生长环境的行为：」
-/
def check_2933b2590f2b_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_2933b2590f2b_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_2933b2590f2b_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_2933b2590f2b_21, and_assoc]
example : (check_2933b2590f2b_21 false false false false false false false false, check_2933b2590f2b_21 false false false false false false false true, check_2933b2590f2b_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文
第二十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_2933b2590f2b_24 := reached 20250101
theorem rule_2933b2590f2b_24 (d : Nat) (h : check_2933b2590f2b_24 d) (later : Nat) (le : d ≤ later) :
    check_2933b2590f2b_24 later := reached_later h le
example : ¬ check_2933b2590f2b_24 20241231 ∧ check_2933b2590f2b_24 20250101 := by
  unfold check_2933b2590f2b_24 reached
  decide

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文
第十一条　担任网格员应当具备下列条件：
（一）拥护中国共产党领导，遵守法律法规，具有良好的政治素质和道德品行；
（二）拥有中华人民共和国国籍、年满十八周岁；
（三）具有符合岗位要求的文化程度；
（四）具备履行职责的身体条件；
（五）具有较好的沟通协调、应急处置能力；
（六）热爱基层工作，热心服务群众；
（七）法律法规规定的其他条件。
全部条件 · 「担任网格员应当具备下列条件：」
-/
def check_2e5a840703cc_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_2e5a840703cc_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2e5a840703cc_11 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_2e5a840703cc_11, and_assoc]
example : (check_2e5a840703cc_11 true true true true true true true, check_2e5a840703cc_11 true true true true true true false, check_2e5a840703cc_11 false true true true true true true) =
    (true, false, false) := by decide

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文
第二十五条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_2e5a840703cc_25 := reached 20231101
theorem rule_2e5a840703cc_25 (d : Nat) (h : check_2e5a840703cc_25 d) (later : Nat) (le : d ≤ later) :
    check_2e5a840703cc_25 later := reached_later h le
example : ¬ check_2e5a840703cc_25 20231031 ∧ check_2e5a840703cc_25 20231101 := by
  unfold check_2e5a840703cc_25 reached
  decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文
第五十九条　违反本条例第五十五条第一款规定，在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由城市管理（综合行政执法）主管部门或者生态环境主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f51297b3b9c9_59 := inBand 1000000 10000000
theorem rule_f51297b3b9c9_59 (fen : Nat) :
    check_f51297b3b9c9_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f51297b3b9c9_59 999999, check_f51297b3b9c9_59 1000000, check_f51297b3b9c9_59 10000000, check_f51297b3b9c9_59 10000001) =
    (false, true, true, false) := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文
第六十条　违反本条例第五十六条第二款第一项、第三项规定，排放油烟的餐饮服务业经营者、单位食堂未按照规定安装油烟净化等污染防治设施、未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由城市管理（综合行政执法）主管部门或者生态环境主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第五十六条第二款第二项规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理（综合行政执法）主管部门或者生态环境主管部门责令改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
违反本条例第五十六条第三款规定，在当地人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理（综合行政执法）主管部门或者生态环境主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_f51297b3b9c9_60 := inBand 500000 5000000
theorem rule_f51297b3b9c9_60 (fen : Nat) :
    check_f51297b3b9c9_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f51297b3b9c9_60 499999, check_f51297b3b9c9_60 500000, check_f51297b3b9c9_60 5000000, check_f51297b3b9c9_60 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文
第十一条　本市实行大运河文化遗产预保护制度。
大运河文化遗产普查发现或者有关单位、个人提出，经市、县（市、区）人民政府文化和旅游主管部门初步认定具有保护价值但是尚未列入保护名录的文化遗产，市、县（市、区）人民政府文化和旅游主管部门应当会同有关部门及时组织专家进行论证，确定为预保护对象的，应当自确定之日起七个工作日内向所有权人、管理人或者使用人发出预保护通知，告知其采取相应的保护措施和六十日的预保护期限。
预保护通知发出之日起六十日内，市、县（市、区）人民政府文化和旅游主管部门应当会同有关部门决定是否列入大运河文化遗产保护名录。列入大运河文化遗产保护名录的，市、县（市、区）人民政府文化和旅游主管部门应当及时告知所有权人、管理人或者使用人。预保护期限届满未列入大运河文化遗产保护名录的，预保护失效。
工作日数余量 · 「自确定之日起七个工作日内」
-/
def check_3f97e241c666_11 := remaining .workday 7
theorem rule_3f97e241c666_11 (used : Nat) :
    (∃ r : Int, check_3f97e241c666_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_3f97e241c666_11 .workday 6, check_3f97e241c666_11 .workday 7, check_3f97e241c666_11 .workday 8, check_3f97e241c666_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文
第二十五条　照护服务人员应当身心健康，遵守失能老年人照护服务相关规范和标准，维护失能老年人的人格尊严和其他合法权益。
照护服务人员不得有下列行为：
（一）采取殴打、恐吓、侮辱、谩骂、呵斥、孤立、饿饭、捆绑约束、违反医疗规范喂食安眠药等方式对待失能老年人；
（二）不及时对失能老年人采取救护措施，不及时处理失能老年人便溺，或者不及时回应失能老年人合理服务诉求等照护服务失职行为；
（三）盗窃、骗取、强行索要或者故意损毁失能老年人的财物；
（四）泄露在照护服务工作中知悉的失能老年人隐私；
（五）其他违反法律法规、公序良俗或者职业道德的行为。
禁止行为 · 「照护服务人员不得有下列行为：」
-/
def check_ce119d5a9910_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce119d5a9910_25 (x1 x2 x3 x4 x5 : Bool) :
    check_ce119d5a9910_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce119d5a9910_25, and_assoc]
example : (check_ce119d5a9910_25 false false false false false, check_ce119d5a9910_25 false false false false true, check_ce119d5a9910_25 true false false false false) =
    (false, true, true) := by decide

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文
第三十四条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_ce119d5a9910_34 := reached 20230501
theorem rule_ce119d5a9910_34 (d : Nat) (h : check_ce119d5a9910_34 d) (later : Nat) (le : d ≤ later) :
    check_ce119d5a9910_34 later := reached_later h le
example : ¬ check_ce119d5a9910_34 20230430 ∧ check_ce119d5a9910_34 20230501 := by
  unfold check_ce119d5a9910_34 reached
  decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第十四条　户外广告设施和招牌的设置人应当在设置完成后十日内，向城市管理（综合行政执法）部门相关信息技术平台明示设置位置、内容、规格、形式等设置信息。
城市管理（综合行政执法）部门发现户外广告设施或者招牌不符合专项规划、设置方案、技术规范和城镇容貌标准等要求的，应当督促设置人及时纠正。
日数余量 · 「十日内」
-/
def check_6686af0e959d_14 := remaining .day 10
theorem rule_6686af0e959d_14 (used : Nat) :
    (∃ r : Int, check_6686af0e959d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6686af0e959d_14 .day 9, check_6686af0e959d_14 .day 10, check_6686af0e959d_14 .day 11, check_6686af0e959d_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第二十一条　大型户外广告设施设置许可被撤销、期限届满未延续或者延续申请未获得批准的，设置人应当在许可被撤销或者期限届满后十日内将其拆除、清理。
临时大型户外广告设施应当在设置期限届满后两日内拆除、清理。
因专项规划调整、公共基础设施建设等公共利益需要，大型户外广告设施在许可期限内需要拆除或者清理的，原审批机关应当撤回设置许可，设置人应当按照要求拆除或者清理。因此给设置人造成财产损失的，应当依法给予补偿。
日数余量 · 「十日内」
-/
def check_6686af0e959d_21 := remaining .day 10
theorem rule_6686af0e959d_21 (used : Nat) :
    (∃ r : Int, check_6686af0e959d_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6686af0e959d_21 .day 9, check_6686af0e959d_21 .day 10, check_6686af0e959d_21 .day 11, check_6686af0e959d_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第三十七条　违反本条例第十一条规定，设置非大型户外广告设施或者设置招牌，不符合设置方案、技术规范要求的，由城市管理（综合行政执法）部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。法律、法规对处罚另有规定的，依照其规定处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_6686af0e959d_37 := inBand 50000 500000
theorem rule_6686af0e959d_37 (fen : Nat) :
    check_6686af0e959d_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6686af0e959d_37 49999, check_6686af0e959d_37 50000, check_6686af0e959d_37 500000, check_6686af0e959d_37 500001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第三十九条　违反本条例第十七条规定，未经许可设置大型户外广告设施或者临时大型户外广告设施的，由城市管理（综合行政执法）部门责令限期拆除、清理或者采取其他补救措施，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6686af0e959d_39 := inBand 200000 2000000
theorem rule_6686af0e959d_39 (fen : Nat) :
    check_6686af0e959d_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6686af0e959d_39 199999, check_6686af0e959d_39 200000, check_6686af0e959d_39 2000000, check_6686af0e959d_39 2000001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十一条　违反本条例第二十一条第一款规定，大型户外广告设施设置许可被撤销、期限届满未延续或者延续申请未获得批准，设置人未在规定期限内拆除、清理的，由城市管理（综合行政执法）部门责令限期拆除、清理；逾期不拆除、清理的，处二千元以上二万元以下罚款。
违反本条例第二十一条第二款规定，临时大型户外广告设施设置许可期限届满后未及时拆除、清理的，由城市管理（综合行政执法）部门责令限期拆除、清理；逾期不拆除、清理的，处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6686af0e959d_41 := inBand 200000 2000000
theorem rule_6686af0e959d_41 (fen : Nat) :
    check_6686af0e959d_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6686af0e959d_41 199999, check_6686af0e959d_41 200000, check_6686af0e959d_41 2000000, check_6686af0e959d_41 2000001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十二条　违反本条例第二十六条第一款规定，利用公益广告设施发布商业广告，或者在公益广告中夹带商业广告内容的，由城市管理（综合行政执法）部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6686af0e959d_42 := inBand 200000 2000000
theorem rule_6686af0e959d_42 (fen : Nat) :
    check_6686af0e959d_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6686af0e959d_42 199999, check_6686af0e959d_42 200000, check_6686af0e959d_42 2000000, check_6686af0e959d_42 2000001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十四条　违反本条例第三十条第一项、第四项至第六项关于招牌设置规定的，依照相关法律、法规规定予以处罚；法律、法规未作规定的，依照本条例第三十七条的规定予以处罚。
违反本条例第三十条第二项、第三项规定，在建（构）筑物（含裙楼）顶部设置招牌或者在墙体设置的招牌超出建（构）筑物（含裙楼）顶部、超过坡屋顶屋檐的，由城市管理（综合行政执法）部门责令限期拆除、清理，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6686af0e959d_44 := inBand 100000 1000000
theorem rule_6686af0e959d_44 (fen : Nat) :
    check_6686af0e959d_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6686af0e959d_44 99999, check_6686af0e959d_44 100000, check_6686af0e959d_44 1000000, check_6686af0e959d_44 1000001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十五条　违反本条例第三十二条规定，未及时拆除招牌并恢复附着物原状的，由城市管理（综合行政执法）部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_6686af0e959d_45 := inBand 50000 200000
theorem rule_6686af0e959d_45 (fen : Nat) :
    check_6686af0e959d_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_6686af0e959d_45 49999, check_6686af0e959d_45 50000, check_6686af0e959d_45 200000, check_6686af0e959d_45 200001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十六条　违反本条例第三十四条第一款第二项规定，大型户外广告设施、以桥梁为载体设置的广告设施经安全检测不合格，未按照规定采取整修、更新等措施消除安全隐患的，由城市管理（综合行政执法）部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6686af0e959d_46 := inBand 100000 1000000
theorem rule_6686af0e959d_46 (fen : Nat) :
    check_6686af0e959d_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6686af0e959d_46 99999, check_6686af0e959d_46 100000, check_6686af0e959d_46 1000000, check_6686af0e959d_46 1000001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十七条　违反本条例第三十五条规定，户外广告设施或者招牌存在以下情形之一的，由城市管理（综合行政执法）部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款：
1.  出现破损、倾斜、残缺或者污损、严重褪色等情形，未及时进行维修、更新的；
2.  以霓虹灯、电子显示装置、灯箱等形式设置的设施，未保持功能正常、显示完整的；
3.  以霓虹灯、电子显示装置、灯箱等形式设置的设施，画面、图案、文字等残缺或者显示异常，未及时进行维修、更换的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_6686af0e959d_47 := inBand 50000 500000
theorem rule_6686af0e959d_47 (fen : Nat) :
    check_6686af0e959d_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6686af0e959d_47 49999, check_6686af0e959d_47 50000, check_6686af0e959d_47 500000, check_6686af0e959d_47 500001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十八条　城市管理（综合行政执法）、行政审批服务部门和其他有关职能部门及其工作人员，在户外广告设施和招牌设置监督管理工作中有下列情形之一的，对其直接负责的主管人员和直接责任人员依法给予处分，涉嫌犯罪的移送监察或者司法机关：
（一）违法发放或者违法不予发放户外广告设施设置许可证的；
（二）对户外广告设施设置许可证延续申请违法准予延续或者违法不准予延续的；
（三）违法采取行政强制措施或者违法进行行政处罚的；
（四）发现户外广告设施和招牌设置违法行为不及时查处，造成损害后果或者不良社会影响的；
（五）索取或者收受他人财物的；
（六）有其他滥用职权、玩忽职守或者徇私舞弊行为的。
任一情形 · 「城市管理（综合行政执法）、行政审批服务部门和其他有关职能部门及其工作人员，在户外广告设施和招牌设置监督管理工作中有下列情形之一的，对其直接负责的主管人员和直接责任人员依法给予处分，涉嫌犯罪的移送监察或者司法机关：」
-/
def check_6686af0e959d_48 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6686af0e959d_48 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6686af0e959d_48 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6686af0e959d_48, and_assoc]
example : (check_6686af0e959d_48 false false false false false false, check_6686af0e959d_48 false false false false false true, check_6686af0e959d_48 true false false false false false) =
    (false, true, true) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十九条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_6686af0e959d_49 := reached 20220101
theorem rule_6686af0e959d_49 (d : Nat) (h : check_6686af0e959d_49 d) (later : Nat) (le : d ≤ later) :
    check_6686af0e959d_49 later := reached_later h le
example : ¬ check_6686af0e959d_49 20211231 ∧ check_6686af0e959d_49 20220101 := by
  unfold check_6686af0e959d_49 reached
  decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文
第十五条　市级、县级文物保护单位的保护范围，由市、县（市、区）文物主管部门会同同级自然资源和规划、退役军人事务等部门拟定，报市、县（市、区）人民政府划定并公布。
在文物保护单位的保护范围内，禁止下列行为：
（一）擅自设置户外广告设施；
（二）修建人造景点；
（三）擅自进行爆破、钻探、挖掘等作业或者栽植、移植大型乔木和修建建筑物、构筑物；
（四）生产、储存或者使用易燃、易爆、有毒、腐蚀性等危害文物安全的物品；
（五）建窑、取土、采石、采砂、开矿、毁林、排污、深翻土地；
（六）进行与文物保护无关的其他工程建设；
（七）其他可能损害文物保护单位安全及其环境的行为。
禁止行为 · 「在文物保护单位的保护范围内，禁止下列行为：」
-/
def check_306def16cd77_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_306def16cd77_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_306def16cd77_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_306def16cd77_15, and_assoc]
example : (check_306def16cd77_15 false false false false false false false, check_306def16cd77_15 false false false false false false true, check_306def16cd77_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文
第十七条　不可移动文物保护管理责任人按照下列规定确定：
（一）国有不可移动文物，其使用人为保护管理责任人；
（二）非国有不可移动文物，其所有人为保护管理责任人；
（三）不可移动文物所有权不明确、国有不可移动文物无使用人或者使用人不明确的，由县（市、区）人民政府指定保护管理责任人。
县（市、区）文物主管部门应当于不可移动文物核定公布之日起三十日内，与本行政区域内不可移动文物保护管理责任人签订文物保护管理责任书，明确管理制度，加强对保护管理责任人的管理。
对于非国有不可移动文物的保护管理责任人，所在地县（市、区）人民政府在必要时，可以给予适当补助。
日数余量 · 「三十日内」
-/
def check_306def16cd77_17 := remaining .day 30
theorem rule_306def16cd77_17 (used : Nat) :
    (∃ r : Int, check_306def16cd77_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_306def16cd77_17 .day 29, check_306def16cd77_17 .day 30, check_306def16cd77_17 .day 31, check_306def16cd77_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文
第二十条　在工程建设和生产活动中，发现文物或者疑似文物的，按照下列规定处置：
（一）施工单位或者生产者应当立即停止工程施工或者生产活动，保护好现场，同时向县（市、区）文物主管部门和公安机关报告，并及时向文物主管部门上交出土文物；
（二）县（市、区）文物主管部门和公安机关接到报告后，应当立即到达现场，依法采取保护措施；
（三）县（市、区）文物主管部门应当在接到报告之日起七日内提出处理意见，告知有关单位和个人；需要进行考古勘探、发掘的，依法履行审批程序。
依照前款规定发现的文物属于国家所有，任何单位或者个人不得哄抢、私分、藏匿、损坏、出售。
日数余量 · 「七日内」
-/
def check_306def16cd77_20 := remaining .day 7
theorem rule_306def16cd77_20 (used : Nat) :
    (∃ r : Int, check_306def16cd77_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_306def16cd77_20 .day 6, check_306def16cd77_20 .day 7, check_306def16cd77_20 .day 8, check_306def16cd77_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文
第四十二条　违反本条例规定，在文物保护单位的保护范围内，生产、储存或者使用易燃、易爆、有毒、腐蚀性等危害文物安全的物品的，由市、县（市、区）文物主管部门或者综合行政执法部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款；造成严重后果的，处二十万元以上五十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_306def16cd77_42 := inBand 5000000 20000000
theorem rule_306def16cd77_42 (fen : Nat) :
    check_306def16cd77_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_306def16cd77_42 4999999, check_306def16cd77_42 5000000, check_306def16cd77_42 20000000, check_306def16cd77_42 20000001) =
    (false, true, true, false) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文
第四十三条　违反本条例规定，不可移动文物保护管理责任人有下列情形之一的，由市、县（市、区）文物主管部门或者综合行政执法部门责令改正，处五千元以上五万元以下罚款；造成严重后果的，处五万元以上五十万元以下罚款：
（一）擅自改变不可移动文物建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰；
（二）擅自改建、添建或者拆除与不可移动文物相关的建筑物以及其他设施。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_306def16cd77_43 := inBand 500000 5000000
theorem rule_306def16cd77_43 (fen : Nat) :
    check_306def16cd77_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_306def16cd77_43 499999, check_306def16cd77_43 500000, check_306def16cd77_43 5000000, check_306def16cd77_43 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文
第四十六条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_306def16cd77_46 := reached 20211001
theorem rule_306def16cd77_46 (d : Nat) (h : check_306def16cd77_46 d) (later : Nat) (le : d ≤ later) :
    check_306def16cd77_46 later := reached_later h le
example : ¬ check_306def16cd77_46 20210930 ∧ check_306def16cd77_46 20211001 := by
  unfold check_306def16cd77_46 reached
  decide

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文
第五十五条　违反本条例第四十四条第五项规定，在特殊水体保护区内行驶无防污设备或者防污设备不符合国家规定的机动船舶的，由市、县（市、区）人民政府交通运输主管部门责令限期改正，处五千元以上五万元以下的罚款；逾期未改正的，责令船舶临时停航。
违反本条例第四十四条第七项规定，在特殊水体保护区内洗车、洗衣、涮拖把、清洗宠物以及其他生活物件的，由市、县（市、区）人民政府城市管理（综合行政执法）部门责令停止违法行为，处二百元以上二千元以下的罚款。
在水体清洗装贮过油类、有毒有害污染物的车辆或者容器，由生态环境主管部门依照《中华人民共和国生态环境法典》的规定进行处罚。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_c05b328b2e02_55 := inBand 500000 5000000
theorem rule_c05b328b2e02_55 (fen : Nat) :
    check_c05b328b2e02_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c05b328b2e02_55 499999, check_c05b328b2e02_55 500000, check_c05b328b2e02_55 5000000, check_c05b328b2e02_55 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文
第四十七条　按照国家消防技术标准设有消防控制室的单位违反本条例第二十九条规定，未落实消防控制室值守制度的，由消防救援部门责令限期改正；逾期不改正的，对经营性单位处二万元以上五万元以下罚款，对非经营性单位处五千元以上二万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_3c46f8904565_47 := inBand 2000000 5000000
theorem rule_3c46f8904565_47 (fen : Nat) :
    check_3c46f8904565_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_3c46f8904565_47 1999999, check_3c46f8904565_47 2000000, check_3c46f8904565_47 5000000, check_3c46f8904565_47 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文
第四十八条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_3c46f8904565_48 := reached 20241201
theorem rule_3c46f8904565_48 (d : Nat) (h : check_3c46f8904565_48 d) (later : Nat) (le : d ≤ later) :
    check_3c46f8904565_48 later := reached_later h le
example : ¬ check_3c46f8904565_48 20241130 ∧ check_3c46f8904565_48 20241201 := by
  unfold check_3c46f8904565_48 reached
  decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第十条　建设单位应当在物业交付使用十五日前与选聘的物业服务人对物业服务区域内的物业共用部位、共用设施设备进行承接查验。物业承接查验按照下列程序进行：
（一）确定物业承接查验方案；
（二）移交有关图纸资料；
（三）查验共用部位、共用设施设备；
（四）解决查验发现的问题；
（五）确认现场查验结果；
（六）签订物业承接查验协议；
（七）办理物业交接手续。
县（市、区）人民政府住房城乡建设主管部门、街道办事处、乡镇人民政府有权对本行政区域内的物业承接查验活动进行指导和监督。对物业承接查验发现的问题，建设单位应当在三十日内予以整改，或者委托提供前期物业服务的物业服务人整改，整改费用由建设单位承担。
建设单位应当在物业承接查验协议签订之日起十日内办理物业交接手续，向物业服务人移交物业服务所需资料、物业服务用房以及其他物业共用部位、共用设施设备。
物业交接后，发现存在隐蔽工程质量问题，影响房屋结构安全和正常使用的，建设单位应当负责修复；给业主造成经济损失的，建设单位应当依法承担赔偿责任。
物业服务人应当自物业承接查验协议签订之日起三日内，将承接查验结果在物业服务区域内显著位置公示，公示时间不得少于十五日。
日数余量 · 「三十日内」
-/
def check_1d5ed61d42c6_10 := remaining .day 30
theorem rule_1d5ed61d42c6_10 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1d5ed61d42c6_10 .day 29, check_1d5ed61d42c6_10 .day 30, check_1d5ed61d42c6_10 .day 31, check_1d5ed61d42c6_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第十七条　有下列情形之一的，建设单位或者提供前期物业服务的物业服务人应当在五日内报告县（市、区）人民政府住房城乡建设主管部门：
（一）向首位业主交付物业；
（二）已交付业主人数的比例达到百分之二十五；
（三）已交付业主人数的比例达到百分之五十；
（四）已交付的业主专有部分面积的比例达到百分之五十。
县（市、区）人民政府住房城乡建设主管部门应当及时将前款所列交付情况告知街道办事处、乡镇人民政府，实现信息共享。
符合《山东省物业管理条例》规定的首次业主大会会议召开条件的，街道办事处、乡镇人民政府应当在六十日内组建业主大会筹备组。
筹备组由七人以上单数组成，由业主、建设单位和街道办事处、乡镇人民政府、居民委员会、村民委员会等派员组成，其中业主所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处、乡镇人民政府所派人员担任。
筹备组应当自成立之日起十日内，将其成员名单和工作职责在物业服务区域内显著位置进行公告，公告时间不得少于七日。
日数余量 · 「五日内」
-/
def check_1d5ed61d42c6_17 := remaining .day 5
theorem rule_1d5ed61d42c6_17 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_1d5ed61d42c6_17 .day 4, check_1d5ed61d42c6_17 .day 5, check_1d5ed61d42c6_17 .day 6, check_1d5ed61d42c6_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第十九条　筹备组应当开展以下工作：
（一）确认业主身份、人数以及所拥有的专有部分面积，确定业主在首次业主大会会议上的投票权数；
（二）确定首次业主大会会议召开的时间、地点、形式和内容；
（三）草拟业主大会议事规则、管理规约、业主委员会选举办法和业主委员会工作规则；
（四）提出业主委员会委员、候补委员候选人产生办法，确定业主委员会委员、候补委员候选人名单；
（五）完成召开首次业主大会会议的其他准备工作。
前款第三项规定的议事规则，应当包括业主大会的议事方式、表决办法，业主委员会的组成、任期、罢免和递补等事项。
筹备组应当就本条第一款确定的事项，在首次业主大会会议召开十五日前，在物业服务区域内显著位置公告，并以书面或者其他方式通知全体业主。业主对业主身份和投票权数等提出异议的，筹备组应当予以复核并告知异议人复核结果。
筹备组应当自成立之日起九十日内，组织召开首次业主大会会议。未能按期组织召开首次业主大会会议的，由街道办事处、乡镇人民政府重新组建业主大会筹备组。
筹备组工作所需经费，由街道办事处、乡镇人民政府承担。
日数余量 · 「自成立之日起九十日内」
-/
def check_1d5ed61d42c6_19 := remaining .day 90
theorem rule_1d5ed61d42c6_19 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_1d5ed61d42c6_19 .day 89, check_1d5ed61d42c6_19 .day 90, check_1d5ed61d42c6_19 .day 91, check_1d5ed61d42c6_19 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第二十三条　业主委员会应当自选举产生之日起三十日内，持下列材料向县（市、区）人民政府住房城乡建设主管部门备案：
（一）筹备组组长签字的业主大会成立和业主委员会选举情况的报告；
（二）业主大会会议决议；
（三）业主大会议事规则；
（四）管理规约；
（五）业主委员会工作规则；
（六）业主委员会委员、候补委员名单和本人基本信息；
（七）法律、法规规定的其他材料。
县（市、区）人民政府住房城乡建设主管部门应当自收到前款规定材料之日起十日内，对符合规定的出具业主委员会备案证明和业主委员会刻制印章证明。业主委员会应当依法刻制、使用、管理印章和开立账户。
业主大会议事规则、管理规约、业主委员会工作规则，业主委员会委员、候补委员发生变更的，业主委员会应当自变更之日起三十日内书面告知县（市、区）人民政府住房城乡建设主管部门。
县（市、区）人民政府住房城乡建设主管部门应当及时将业主委员会备案情况以及本条第三款所列变更情况告知物业所在地的街道办事处、乡镇人民政府，实现信息共享。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_1d5ed61d42c6_23 := remaining .day 30
theorem rule_1d5ed61d42c6_23 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1d5ed61d42c6_23 .day 29, check_1d5ed61d42c6_23 .day 30, check_1d5ed61d42c6_23 .day 31, check_1d5ed61d42c6_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第二十六条　业主委员会委员、候补委员不得实施下列行为：
（一）侵占业主共有收益、广场、绿地等业主共有财产；
（二）利用职务之便接受减免物业服务费、车位租赁费、停车服务费，以及非法收受建设单位、物业服务人或者有利害关系业主提供的财物；
（三）非法使用、转让或者泄露业主、物业使用人信息；
（四）损害业主共同利益的其他行为。
业主委员会委员、候补委员有前款规定行为之一的，或者有《山东省物业管理条例》规定的不适合继续担任业主委员会成员情形的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其委员、候补委员资格；业主大会未作出决定，也未授权业主委员会作出决定的，街道办事处、乡镇人民政府应当督促业主委员会提请业主大会决定。
业主委员会委员、候补委员职务终止的，由业主委员会在物业服务区域内显著位置公告。终止职务的业主委员会委员应当在三日内将其保管的物业管理有关资料、印章和财物移交业主委员会或者居民委员会、村民委员会。
日数余量 · 「三日内」
-/
def check_1d5ed61d42c6_26 := remaining .day 3
theorem rule_1d5ed61d42c6_26 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1d5ed61d42c6_26 .day 2, check_1d5ed61d42c6_26 .day 3, check_1d5ed61d42c6_26 .day 4, check_1d5ed61d42c6_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第二十七条　住宅小区有下列情形之一的，应当成立物业管理委员会，作为临时机构履行物业管理职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经物业所在地街道办事处、乡镇人民政府两次组织后仍未能成立的；
（三）未能选举产生业主委员会或者业主委员会未完成换届选举，经街道办事处、乡镇人民政府两次组织或者指导后仍未能选举产生业主委员会或者新一届业主委员会的。
任一情形 · 「住宅小区有下列情形之一的，应当成立物业管理委员会，作为临时机构履行物业管理职责：」
-/
def check_1d5ed61d42c6_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1d5ed61d42c6_27 (x1 x2 x3 : Bool) :
    check_1d5ed61d42c6_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1d5ed61d42c6_27, and_assoc]
example : (check_1d5ed61d42c6_27 false false false, check_1d5ed61d42c6_27 false false true, check_1d5ed61d42c6_27 true false false) =
    (false, true, true) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第二十八条　物业管理委员会由街道办事处、乡镇人民政府负责组建，由业主代表和街道办事处、乡镇人民政府、居民委员会、村民委员会以及建设单位等派员组成。
物业管理委员会由七人以上单数组成。其中，业主代表不少于二分之一，由街道办事处、乡镇人民政府在业主中推荐产生。物业管理委员会主任由街道办事处、乡镇人民政府或者居民委员会、村民委员会所派人员担任，副主任由街道办事处、乡镇人民政府指定一名业主代表担任。
街道办事处、乡镇人民政府应当自物业管理委员会成立之日起十个工作日内，将成立情况书面告知县（市、区）人民政府住房城乡建设主管部门，并将物业管理委员会成员名单在物业服务区域内显著位置公告。
工作日数余量 · 「自物业管理委员会成立之日起十个工作日内」
-/
def check_1d5ed61d42c6_28 := remaining .workday 10
theorem rule_1d5ed61d42c6_28 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1d5ed61d42c6_28 .workday 9, check_1d5ed61d42c6_28 .workday 10, check_1d5ed61d42c6_28 .workday 11, check_1d5ed61d42c6_28 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第二十九条　物业管理委员会应当依法履行职责，就物业共同管理事项征求全体业主意见，形成业主共同决定。
物业服务区域尚未成立业主大会的，物业管理委员会应当推动成立业主大会，选举产生业主委员会。物业管理委员会应当自业主委员会依法选举产生之日起七日内，与业主委员会办理完毕财物和相关资料移交手续。完成移交手续后，物业管理委员会即行解散。
日数余量 · 「自业主委员会依法选举产生之日起七日内」
-/
def check_1d5ed61d42c6_29 := remaining .day 7
theorem rule_1d5ed61d42c6_29 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1d5ed61d42c6_29 .day 6, check_1d5ed61d42c6_29 .day 7, check_1d5ed61d42c6_29 .day 8, check_1d5ed61d42c6_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第三十三条　物业服务人不得有下列行为：
（一）违反物业服务合同约定，减少物业服务内容、降低物业服务质量和标准；
（二）不按照规定实行明码标价，超出政府指导价浮动幅度制定收费标准，低于服务等级要求提供服务，采取分解收费项目、重复收费、扩大收费范围等方式变相提高收费标准；
（三）强制或者变相强制服务并收费，违反有关规定以保证金、押金等形式变相收费；
（四）占用消防车作业场地，设置妨碍消防车通行的绿化或者障碍物，以乱堆乱放杂物、停放车辆等方式占用、堵塞、封闭消防通道、疏散通道、消防登高面，损坏消防设施；
（五）擅自处分属于业主的物业共用部位、共用设施设备；
（六）擅自拆除、损坏物业服务区域内的建筑物、构筑物及其设施设备；
（七）物业服务合同解除或者终止时，拒不退出或者不按照规定移交物业服务用房和属于业主的档案资料、物品、资金等；
（八）非法使用、转让或者泄露业主、物业使用人信息；
（九）采取停止或者限制供水、供电、供气、供热、通信以及利用电梯、门禁控制系统限制车辆、人员出入等方式催交物业服务费；
（十）骚扰、恐吓、威胁、侮辱、暴力侵害业主；
（十一）法律、法规禁止的其他情形。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_1d5ed61d42c6_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1d5ed61d42c6_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1d5ed61d42c6_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1d5ed61d42c6_33, and_assoc]
example : (check_1d5ed61d42c6_33 false false false false false false false false false false false, check_1d5ed61d42c6_33 false false false false false false false false false false true, check_1d5ed61d42c6_33 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第三十四条　物业服务人应当将下列信息在物业服务区域内显著位置或者通过互联网等技术手段进行公示，并及时更新：
（一）物业服务人的营业执照、项目负责人的姓名、物业服务投诉电话、二十四小时值班电话；
（二）物业服务合同约定的服务等级标准、服务内容、服务期限、收费项目、收费标准、收费方式等；
（三）物业服务合同没有约定的收费服务项目、服务标准和收费标准；
（四）电梯、消防、监控、门禁等设施设备的维修保养单位名称、资质、联系方式和应急处置方案等；
（五）公共收益收支清单和专项维修资金使用情况；
（六）与供水、供电、垃圾清运等专业性服务组织签订的委托服务协议和代收协议；
（七）存在转供水、转供电情况的住宅小区，物业服务人应当定期公示水电损耗情况，到户水电价，向供水、供电专业性服务组织交纳水电费的凭证复印件；需退补水电费差额的，应当公示退补周期和退补明细；
（八）房屋装饰装修以及使用过程中的注意事项；
（九）有关监管部门和专业性服务组织的职责以及联系方式；
（十）法律、法规规定需要公示的其他信息。
业主对公示内容有异议的，物业服务人应当在三日内予以答复。
日数余量 · 「三日内」
-/
def check_1d5ed61d42c6_34 := remaining .day 3
theorem rule_1d5ed61d42c6_34 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_1d5ed61d42c6_34 .day 2, check_1d5ed61d42c6_34 .day 3, check_1d5ed61d42c6_34 .day 4, check_1d5ed61d42c6_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第三十六条　业主大会选聘物业服务人需要街道办事处、乡镇人民政府提供指导的，街道办事处、乡镇人民政府应当提供相应指导。
业主委员会根据业主大会的授权应当与物业服务人签订物业服务合同。物业服务合同签订七日前，应当将物业服务合同文本在物业服务区域内显著位置公示，征求业主意见。
物业服务人应当自签订物业服务合同之日起十日内，向县（市、区）人民政府住房城乡建设主管部门备案。县（市、区）人民政府住房城乡建设主管部门应当将备案信息及时书面告知街道办事处、乡镇人民政府。
日数余量 · 「自签订物业服务合同之日起十日内」
-/
def check_1d5ed61d42c6_36 := remaining .day 10
theorem rule_1d5ed61d42c6_36 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1d5ed61d42c6_36 .day 9, check_1d5ed61d42c6_36 .day 10, check_1d5ed61d42c6_36 .day 11, check_1d5ed61d42c6_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第三十七条　物业服务人应当与业主、业主委员会建立沟通协调机制，采取多种方式听取业主、业主委员会对物业服务的意见建议，至少每半年召开一次座谈会，对合理的意见建议应当采纳，不予采纳的应当在七日内予以答复并说明理由。
日数余量 · 「七日内」
-/
def check_1d5ed61d42c6_37 := remaining .day 7
theorem rule_1d5ed61d42c6_37 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_1d5ed61d42c6_37 .day 6, check_1d5ed61d42c6_37 .day 7, check_1d5ed61d42c6_37 .day 8, check_1d5ed61d42c6_37 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第六十三条　市、县（市、区）人民政府住房城乡建设、公安、自然资源和规划、生态环境、应急管理、消防救援、市场监督管理、城市管理（综合行政执法）等有关部门，应当建立违法行为投诉、举报受理制度，并公布投诉、举报渠道和联系方式。
有关部门接到投诉、举报应当即时登记，属于本部门职权范围的事项，应当及时处理，并在五个工作日内予以回复；不属于本部门职权范围的事项，应当及时移交给有相关职权的部门；接受移交的部门对管理职责有异议的，由所在市、县（市、区）人民政府指定管理部门，不得再自行移交。
行政执法单位需要进入物业服务区域开展执法活动的，业主、业主委员会、物业服务人等应当予以配合。
工作日数余量 · 「五个工作日内」
-/
def check_1d5ed61d42c6_63 := remaining .workday 5
theorem rule_1d5ed61d42c6_63 (used : Nat) :
    (∃ r : Int, check_1d5ed61d42c6_63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1d5ed61d42c6_63 .workday 4, check_1d5ed61d42c6_63 .workday 5, check_1d5ed61d42c6_63 .workday 6, check_1d5ed61d42c6_63 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第六十五条　建设单位违反本条例第十条第三款规定，拒不移交物业服务用房的，由县（市、区）人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_1d5ed61d42c6_65 := inBand 5000000 10000000
theorem rule_1d5ed61d42c6_65 (fen : Nat) :
    check_1d5ed61d42c6_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1d5ed61d42c6_65 4999999, check_1d5ed61d42c6_65 5000000, check_1d5ed61d42c6_65 10000000, check_1d5ed61d42c6_65 10000001) =
    (false, true, true, false) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第六十六条　物业服务人违反本条例第十条第五款规定，未按规定将物业承接查验结果在物业服务区域内显著位置公示的，由县（市、区）人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_1d5ed61d42c6_66 := inBand 500000 5000000
theorem rule_1d5ed61d42c6_66 (fen : Nat) :
    check_1d5ed61d42c6_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1d5ed61d42c6_66 499999, check_1d5ed61d42c6_66 500000, check_1d5ed61d42c6_66 5000000, check_1d5ed61d42c6_66 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市献血办法》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f
原文
第十条　本办法自2022年10月1日起施行。
施行日 · 「本办法自2022年10月1日起施行。」
-/
def check_420836ea8bfc_10 := reached 20221001
theorem rule_420836ea8bfc_10 (d : Nat) (h : check_420836ea8bfc_10 d) (later : Nat) (le : d ≤ later) :
    check_420836ea8bfc_10 later := reached_later h le
example : ¬ check_420836ea8bfc_10 20220930 ∧ check_420836ea8bfc_10 20221001 := by
  unfold check_420836ea8bfc_10 reached
  decide

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文
第十四条　违反本条例第五条、第六条、第七条规定，在禁止燃放烟花爆竹区域燃放烟花爆竹的，由公安机关责令改正，并视情节轻重处以三百元以上五百元以下罚款。
违反本条例第八条规定，在重污染天气期间燃放烟花爆竹的，由公安机关责令改正，并处以五百元罚款。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_b47d31019182_14 := inBand 30000 50000
theorem rule_b47d31019182_14 (fen : Nat) :
    check_b47d31019182_14 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_b47d31019182_14 29999, check_b47d31019182_14 30000, check_b47d31019182_14 50000, check_b47d31019182_14 50001) =
    (false, true, true, false) := by decide

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文
第十六条　违反本条例第十条规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安机关责令停止燃放，并对责任单位处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b47d31019182_16 := inBand 1000000 5000000
theorem rule_b47d31019182_16 (fen : Nat) :
    check_b47d31019182_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b47d31019182_16 999999, check_b47d31019182_16 1000000, check_b47d31019182_16 5000000, check_b47d31019182_16 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文
第二十三条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_b47d31019182_23 := reached 20190101
theorem rule_b47d31019182_23 (d : Nat) (h : check_b47d31019182_23 d) (later : Nat) (le : d ≤ later) :
    check_b47d31019182_23 later := reached_later h le
example : ¬ check_b47d31019182_23 20181231 ∧ check_b47d31019182_23 20190101 := by
  unfold check_b47d31019182_23 reached
  decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第十一条　任何单位或者个人不得有下列行为：
（一）拼装三轮车、四轮车、摩托车或者擅自改变其结构构造；
（二）擅自改变电动自行车的外形尺寸、质量、制动器和其他结构构造或者特征；
（三）使用不符合产品执行标准的配件维修车辆。
禁止行为 · 「任何单位或者个人不得有下列行为：」
-/
def check_c558358b5288_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c558358b5288_11 (x1 x2 x3 : Bool) :
    check_c558358b5288_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c558358b5288_11, and_assoc]
example : (check_c558358b5288_11 false false false, check_c558358b5288_11 false false true, check_c558358b5288_11 true false false) =
    (false, true, true) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第十六条　机动车所有人、驾驶人的住址、联系方式以及持有大型客车、牵引车、城市公交车、中型客车、大型货车驾驶证的驾驶人从业单位等信息发生变化的，应当在信息变更后三十日内，向公安机关交通管理部门备案。
日数余量 · 「三十日内」
-/
def check_c558358b5288_16 := remaining .day 30
theorem rule_c558358b5288_16 (used : Nat) :
    (∃ r : Int, check_c558358b5288_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c558358b5288_16 .day 29, check_c558358b5288_16 .day 30, check_c558358b5288_16 .day 31, check_c558358b5288_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第二十七条　占用、挖掘道路或者开设路口等道路作业，施工单位应当事先征得道路管理部门同意。影响正常通行或者道路交通安全的，应当征得公安机关交通管理部门的同意。公安机关交通管理部门应当在受理申请后五个工作日内提出审核意见。
对未中断交通的施工作业路段，公安机关交通管理部门应当加强交通安全监督检查。
工作日数余量 · 「五个工作日内」
-/
def check_c558358b5288_27 := remaining .workday 5
theorem rule_c558358b5288_27 (used : Nat) :
    (∃ r : Int, check_c558358b5288_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c558358b5288_27 .workday 4, check_c558358b5288_27 .workday 5, check_c558358b5288_27 .workday 6, check_c558358b5288_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第六十四条　违反本条例第八条第二款规定的，处警告或者二十元罚款。
违反本条例第八条第三款、第三十一条第一款规定，三轮车、四轮车从事道路客运经营的，责令停止违法行为，处五千元以上二万元以下罚款。有违法所得的，没收违法所得。
违反本条例第十五条、第三十一条第一款规定，未取得相应从业资格证件，驾驶三轮车、四轮车从事道路客运经营的，责令停止违法行为，处二百元以上二千元以下罚款。
本条第二款、第三款规定的车辆未悬挂机动车号牌的，可以依照《中华人民共和国道路交通安全法》第九十五条的规定予以扣留。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c558358b5288_64 := inBand 500000 2000000
theorem rule_c558358b5288_64 (fen : Nat) :
    check_c558358b5288_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c558358b5288_64 499999, check_c558358b5288_64 500000, check_c558358b5288_64 2000000, check_c558358b5288_64 2000001) =
    (false, true, true, false) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第七十一条　违反本条例第二十六条规定，互联网租赁自行车企业未按照指定数量投放车辆的，由交通运输主管部门责令改正；拒不改正的，限制车辆投放，并处三万元以上五万元以下罚款。
互联网租赁自行车企业未及时清理违规停放、存在安全隐患、不能提供服务的互联网租赁自行车的，由城市管理（综合行政执法）部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_c558358b5288_71 := inBand 3000000 5000000
theorem rule_c558358b5288_71 (fen : Nat) :
    check_c558358b5288_71 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_c558358b5288_71 2999999, check_c558358b5288_71 3000000, check_c558358b5288_71 5000000, check_c558358b5288_71 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第七十三条　违反本条例第三十一条第二款规定的，处警告或者五十元以上一百元以下罚款。
违反本条例第三十二条规定，在禁止通行的道路上行驶的，责令停止违法行为，处二百元罚款；所驾驶的车辆未悬挂机动车号牌的，可以依照《中华人民共和国道路交通安全法》第九十五条的规定予以扣留。
违反本条例第三十三条规定的，处二百元罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_c558358b5288_73 := inBand 5000 10000
theorem rule_c558358b5288_73 (fen : Nat) :
    check_c558358b5288_73 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_c558358b5288_73 4999, check_c558358b5288_73 5000, check_c558358b5288_73 10000, check_c558358b5288_73 10001) =
    (false, true, true, false) := by decide

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文
第二十条　本办法自2023年4月1日起施行。
施行日 · 「本办法自2023年4月1日起施行。」
-/
def check_6f6df8c23dc0_20 := reached 20230401
theorem rule_6f6df8c23dc0_20 (d : Nat) (h : check_6f6df8c23dc0_20 d) (later : Nat) (le : d ≤ later) :
    check_6f6df8c23dc0_20 later := reached_later h le
example : ¬ check_6f6df8c23dc0_20 20230331 ∧ check_6f6df8c23dc0_20 20230401 := by
  unfold check_6f6df8c23dc0_20 reached
  decide

end LocalLaw.Supplement
