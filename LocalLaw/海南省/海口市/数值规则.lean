import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文
第七条　在万绿园内设置商业服务摊点，应当符合万绿园总体规划，依法办理相关手续，按照指定的地点从事经营活动，并遵守万绿园管理规定。
擅自在万绿园内设置商业服务摊点的，由综合行政执法部门责令停止侵害、恢复原状，处五百元以上五千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081817db1b755017dbd81d4122142 := inBand 50000 500000
theorem rule_ff8081817db1b755017dbd81d4122142 (fen : Nat) :
    fine_ff8081817db1b755017dbd81d4122142 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081817db1b755017dbd81d4122142 49999, fine_ff8081817db1b755017dbd81d4122142 50000, fine_ff8081817db1b755017dbd81d4122142 500000, fine_ff8081817db1b755017dbd81d4122142 500001) =
    (false, true, true, false) := by decide

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文
第九条　代表建议、批评和意见交办的期限为：在市人民代表大会会议期间提出的，在大会闭会之后召开的第一次常委会会议上交办；在市人民代表大会闭会期间提出的，自收到之日起十日内交办。
市人民政府对交办的代表建议、批评和意见，应当自交办之日起三十日内确定并转交承办单位办理。具体协调工作由市人民政府办公室负责。
期限余量 · 「自交办之日起三十日内」
-/
def left_ff80818198a7ecd40198d0db71937b0e := remaining .day 30
theorem rule_ff80818198a7ecd40198d0db71937b0e (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198d0db71937b0e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7ecd40198d0db71937b0e .day 29, left_ff80818198a7ecd40198d0db71937b0e .day 30, left_ff80818198a7ecd40198d0db71937b0e .day 31, left_ff80818198a7ecd40198d0db71937b0e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文
第二十二条　违反本规定第十三条第二款规定，擅自设置、移动、涂改或者损毁传统村落标志牌的，由综合行政执法部门责令限期改正；逾期不改正的，对单位处五千元以上一万元以下的罚款，对个人处五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff808181842c261c018488ce70d454f3 := inBand 500000 1000000
theorem rule_ff808181842c261c018488ce70d454f3 (fen : Nat) :
    fine_ff808181842c261c018488ce70d454f3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181842c261c018488ce70d454f3 499999, fine_ff808181842c261c018488ce70d454f3 500000, fine_ff808181842c261c018488ce70d454f3 1000000, fine_ff808181842c261c018488ce70d454f3 1000001) =
    (false, true, true, false) := by decide

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文
第二十五条　犬类免疫证明、养犬登记证、智能犬牌、电子识别标识丢失或者损毁的，养犬人应当自丢失之日起十五日内到原发证或者登记机关申请补办、补植。逾期不补办、补植的，按照无证无牌养犬处理。
期限余量 · 「自丢失之日起十五日内」
-/
def left_ff80808175265dd40176888b79460748 := remaining .day 15
theorem rule_ff80808175265dd40176888b79460748 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176888b79460748 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd40176888b79460748 .day 14, left_ff80808175265dd40176888b79460748 .day 15, left_ff80808175265dd40176888b79460748 .day 16, left_ff80808175265dd40176888b79460748 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文
第二十四条　工程施工单位擅自倾倒、抛撒或者堆放工程施工过程中产生的建筑垃圾的，由综合行政执法部门责令改正，没收违法所得，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081818c24e05b018c9b11816b49ca := inBand 10000000 100000000
theorem rule_ff8081818c24e05b018c9b11816b49ca (fen : Nat) :
    fine_ff8081818c24e05b018c9b11816b49ca fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081818c24e05b018c9b11816b49ca 9999999, fine_ff8081818c24e05b018c9b11816b49ca 10000000, fine_ff8081818c24e05b018c9b11816b49ca 100000000, fine_ff8081818c24e05b018c9b11816b49ca 100000001) =
    (false, true, true, false) := by decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文
第十六条　竞标中标人应当在中标后3个月内，持中标通知书向市交通部门申领出租汽车经营资格证和车辆运营证。中标人逾期未申领出租汽车经营资格证和车辆运营证的，丧失中标资格。
市交通部门应当自接到申请之日起10日内对中标人核发出租汽车经营资格证；对符合本条例第十二条条件的出租汽车核发车辆运营证，不予核发证件的，应当书面说明理由。车辆运营证实行一车一证。
出租汽车经营资格证、车辆运营证的有效期限，最长不得超过其中标取得的经营许可期限。
期限余量 · 「自接到申请之日起10日内」
-/
def left_4028abcc612777930161286f96962dba := remaining .day 10
theorem rule_4028abcc612777930161286f96962dba (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286f96962dba .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161286f96962dba .day 9, left_4028abcc612777930161286f96962dba .day 10, left_4028abcc612777930161286f96962dba .day 11, left_4028abcc612777930161286f96962dba .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文
第四十五条　市人民代表大会及其常务委员会会议通过的地方性法规，应当在地方性法规通过后十五日内，向省人民代表大会常务委员会报请批准。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161282722bc69d4 := remaining .day 15
theorem rule_4028abcc612777930161282722bc69d4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282722bc69d4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282722bc69d4 .day 14, left_4028abcc612777930161282722bc69d4 .day 15, left_4028abcc612777930161282722bc69d4 .day 16, left_4028abcc612777930161282722bc69d4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文
第五十六条　违反本条例的规定，擅自设置、移动、涂改或者损毁历史文化街区、历史建筑、非物质文化遗产项目场所保护标志牌或者保护标志的，由综合行政执法部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处二千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819150458d0191b300e82363e3 := inBand 1000000 5000000
theorem rule_ff8081819150458d0191b300e82363e3 (fen : Nat) :
    fine_ff8081819150458d0191b300e82363e3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819150458d0191b300e82363e3 999999, fine_ff8081819150458d0191b300e82363e3 1000000, fine_ff8081819150458d0191b300e82363e3 5000000, fine_ff8081819150458d0191b300e82363e3 5000001) =
    (false, true, true, false) := by decide

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文
第二十八条　违反本规定第二十四条规定的，由市古树名木行政主管部门按每株处3000元以上2万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「3000元以上2万元以下罚款」
-/
def fine_4028abcc612777930161280f85814ff1 := inBand 300000 2000000
theorem rule_4028abcc612777930161280f85814ff1 (fen : Nat) :
    fine_4028abcc612777930161280f85814ff1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (fine_4028abcc612777930161280f85814ff1 299999, fine_4028abcc612777930161280f85814ff1 300000, fine_4028abcc612777930161280f85814ff1 2000000, fine_4028abcc612777930161280f85814ff1 2000001) =
    (false, true, true, false) := by decide

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文
第二十一条　违反本办法规定，建设单位、施工单位有下列行为之一，由生态环境行政主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工：
（一）超过噪声排放标准排放建筑施工噪声的；
（二）未按照规定取得证明，在噪声敏感建筑物集中区域十二时至十四时，二十二时至次日六时进行产生噪声的建筑施工作业的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181927f12760193ddd9d9650db7 := inBand 1000000 10000000
theorem rule_ff808181927f12760193ddd9d9650db7 (fen : Nat) :
    fine_ff808181927f12760193ddd9d9650db7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f12760193ddd9d9650db7 999999, fine_ff808181927f12760193ddd9d9650db7 1000000, fine_ff808181927f12760193ddd9d9650db7 10000000, fine_ff808181927f12760193ddd9d9650db7 10000001) =
    (false, true, true, false) := by decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文
第八十三条　城乡规划主管部门做出责令停止建设或者限期拆除决定后，当事人不停止建设或者逾期不拆除的，城乡规划主管部门应当自逾期之日起15日内向市或者区人民政府报告，市或者区人民政府可以责成有关部门采取查封施工现场、强制拆除违法建设工程、清理现场等措施。
期限余量 · 「自逾期之日起15日内」
-/
def left_4028abcc612777930161280def044e5f := remaining .day 15
theorem rule_4028abcc612777930161280def044e5f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280def044e5f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280def044e5f .day 14, left_4028abcc612777930161280def044e5f .day 15, left_4028abcc612777930161280def044e5f .day 16, left_4028abcc612777930161280def044e5f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文
第五十三条　违反本条例第三十五条规定，乘客不遵守有关乘车规定的，由市公交客运管理机构责令改正，可并处以50元以上100元以下的罚款。
罚款区间 · 「50元以上100元以下的罚款」
-/
def fine_4028abcc612777930161286cff4f2b5e := inBand 5000 10000
theorem rule_4028abcc612777930161286cff4f2b5e (fen : Nat) :
    fine_4028abcc612777930161286cff4f2b5e fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_4028abcc612777930161286cff4f2b5e 4999, fine_4028abcc612777930161286cff4f2b5e 5000, fine_4028abcc612777930161286cff4f2b5e 10000, fine_4028abcc612777930161286cff4f2b5e 10001) =
    (false, true, true, false) := by decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文
第六条　城市容貌管理按照《海南省城乡容貌和环境卫生管理条例》等有关规定实行责任区制度和包卫生、包容貌、包秩序的“门前三包”责任制，责任人应当保证责任区符合城市容貌标准。任何单位和个人都负有维护城市容貌的义务，有权对违反本规定的行为进行劝阻和举报。
城市容貌行政主管部门、综合行政执法部门应当设立投诉电话，受理有关投诉和举报，并应当自受理投诉之日起十五个工作日内将处理情况答复投诉人。
期限余量 · 「自受理投诉之日起十五个工作日内」
-/
def left_ff808181844232f7018489f794e0198c := remaining .workday 15
theorem rule_ff808181844232f7018489f794e0198c (used : Nat) :
    (∃ r : Int, left_ff808181844232f7018489f794e0198c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181844232f7018489f794e0198c .workday 14, left_ff808181844232f7018489f794e0198c .workday 15, left_ff808181844232f7018489f794e0198c .workday 16, left_ff808181844232f7018489f794e0198c .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文
第三十二条　有关行政管理部门应当对综合执法部门的执法工作进行业务协助。
综合执法部门查处违法行为需要查询有关资料的，有关行政管理部门应当自收到协助函件之日起三个工作日内无偿提供。
属于有关行政管理部门职责范围，需要其提供专业认定意见的事项，有关行政管理部门应当自收到协助函件之日起七个工作日内出具明确的专业认定意见并附相关依据；情况复杂不能按时提供的，有关行政管理部门应当以书面形式说明理由并明确答复期限。
有关行政管理部门职责范围以外、需要出具其他专业认定意见的事项，由综合执法部门委托专业机构进行认定。
期限余量 · 「自收到协助函件之日起七个工作日内」
-/
def left_ff8081817e8f99c0017e96678ebd42a3 := remaining .workday 7
theorem rule_ff8081817e8f99c0017e96678ebd42a3 (used : Nat) :
    (∃ r : Int, left_ff8081817e8f99c0017e96678ebd42a3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817e8f99c0017e96678ebd42a3 .workday 6, left_ff8081817e8f99c0017e96678ebd42a3 .workday 7, left_ff8081817e8f99c0017e96678ebd42a3 .workday 8, left_ff8081817e8f99c0017e96678ebd42a3 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文
第六条　市园林绿化行政主管部门应当会同市规划行政主管部门，依据城市总体规划组织编制绿地系统规划，报市人民政府批准，并自批准之日起30个工作日内将该规划报市人民代表大会常务委员会（以下称市人大常委会）和省住房城乡建设行政主管部门备案。
期限余量 · 「自批准之日起30个工作日内」
-/
def left_4028abcc612777930161280fd8095042 := remaining .workday 30
theorem rule_4028abcc612777930161280fd8095042 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280fd8095042 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc612777930161280fd8095042 .workday 29, left_4028abcc612777930161280fd8095042 .workday 30, left_4028abcc612777930161280fd8095042 .workday 31, left_4028abcc612777930161280fd8095042 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文
第六条　市市政行政主管部门应当会同市规划行政主管部门依法组织编制城市黄线专项规划，确定各类城市基础设施的总体布局、区位、用地规模、界线和相关管控要求，报市人民政府审查批准后纳入城市控制性详细规划。
编制城市黄线专项规划，应当公开征求社会公众的意见，并组织有关部门和专家进行审查。
城市黄线专项规划经批准后三十日内，市人民政府应当依法向社会公布，并报市人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161282c660a6f80 := remaining .day 30
theorem rule_4028abcc612777930161282c660a6f80 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282c660a6f80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282c660a6f80 .day 29, left_4028abcc612777930161282c660a6f80 .day 30, left_4028abcc612777930161282c660a6f80 .day 31, left_4028abcc612777930161282c660a6f80 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文
第四十条　违反本条例第十八条规定，未取得相应资质，擅自从事园林绿化设计和监理的，由综合行政执法部门责令停止设计和监理，没收违法所得，并可处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081817d99878a017dbd74d8076093 := inBand 1000000 3000000
theorem rule_ff8081817d99878a017dbd74d8076093 (fen : Nat) :
    fine_ff8081817d99878a017dbd74d8076093 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817d99878a017dbd74d8076093 999999, fine_ff8081817d99878a017dbd74d8076093 1000000, fine_ff8081817d99878a017dbd74d8076093 3000000, fine_ff8081817d99878a017dbd74d8076093 3000001) =
    (false, true, true, false) := by decide

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文
第四十三条　在城市桥梁上架设各类市政管线的，应当向市城市管理部门提出申请，并提供下列材料：
（一）建设工程规划许可证；
（二）建筑工程施工许可证；
（三）施工组织设计方案；
（四）安全评估报告；
（五）事故预警和应急抢救方案；
（六）管线架设设计图纸；
（七）桥梁专家的意见建议。
市城市管理部门应当自受理申请之日起二十日内作出批准或者不批准的决定；不予批准的，应当书面说明理由。影响交通安全的，市城市管理部门在批准前，应当征得公安交通管理部门同意。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081819aedd494019b5180b0fd53c1 := remaining .day 20
theorem rule_ff8081819aedd494019b5180b0fd53c1 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b5180b0fd53c1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819aedd494019b5180b0fd53c1 .day 19, left_ff8081819aedd494019b5180b0fd53c1 .day 20, left_ff8081819aedd494019b5180b0fd53c1 .day 21, left_ff8081819aedd494019b5180b0fd53c1 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文
第十条　房地产中介服务机构及其分支机构变更本办法第九条的事项或者终止的，应当自变更或者终止之日起三十日内，办理备案变更或者注销手续。
期限余量 · 「自变更或者终止之日起三十日内」
-/
def left_ff8081818b1e3847018b26a28b4e15b7 := remaining .day 30
theorem rule_ff8081818b1e3847018b26a28b4e15b7 (used : Nat) :
    (∃ r : Int, left_ff8081818b1e3847018b26a28b4e15b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818b1e3847018b26a28b4e15b7 .day 29, left_ff8081818b1e3847018b26a28b4e15b7 .day 30, left_ff8081818b1e3847018b26a28b4e15b7 .day 31, left_ff8081818b1e3847018b26a28b4e15b7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文
第二十七条　房屋经鉴定为危险房屋且威胁公共安全的，房屋安全鉴定单位应当在向委托人出具房屋安全鉴定报告的四十八小时内将该报告报送市房屋行政管理部门备案。
市房屋行政管理部门应当自收到备案报告之日起三日内将该危险房屋的区位、栋号、房号等情况通过官方网站、张贴告示等形式向社会公告，并依法处理。
期限余量 · 「自收到备案报告之日起三日内」
-/
def left_4028abcc612777930161280da8374e18 := remaining .day 3
theorem rule_4028abcc612777930161280da8374e18 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280da8374e18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161280da8374e18 .day 2, left_4028abcc612777930161280da8374e18 .day 3, left_4028abcc612777930161280da8374e18 .day 4, left_4028abcc612777930161280da8374e18 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文
第十七条　房屋出租人应当自房屋租赁合同签订、变更、终止之日起三十日内，自行或者委托他人到区房屋行政管理部门办理房屋租赁备案手续。
房屋承租人应当协助房屋出租人办理房屋租赁备案手续。
通过房地产经纪机构签订、变更、终止房屋租赁合同的，房地产经纪机构可以为房屋出租人办理房屋租赁备案手续提供便利。
区房屋行政管理部门应当逐步实行房屋租赁网上备案。
期限余量 · 「自房屋租赁合同签订、变更、终止之日起三十日内」
-/
def left_ff808181844230ec018489fe6ebb76eb := remaining .day 30
theorem rule_ff808181844230ec018489fe6ebb76eb (used : Nat) :
    (∃ r : Int, left_ff808181844230ec018489fe6ebb76eb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844230ec018489fe6ebb76eb .day 29, left_ff808181844230ec018489fe6ebb76eb .day 30, left_ff808181844230ec018489fe6ebb76eb .day 31, left_ff808181844230ec018489fe6ebb76eb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文
第三十一条　违反本办法第十九条的规定，运输单位或者个人未采取密闭或者其他措施防止物料遗撒的，由综合行政执法部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081817fd9834101803a66ab424a23 := inBand 200000 2000000
theorem rule_ff8081817fd9834101803a66ab424a23 (fen : Nat) :
    fine_ff8081817fd9834101803a66ab424a23 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081817fd9834101803a66ab424a23 199999, fine_ff8081817fd9834101803a66ab424a23 200000, fine_ff8081817fd9834101803a66ab424a23 2000000, fine_ff8081817fd9834101803a66ab424a23 2000001) =
    (false, true, true, false) := by decide

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文
第九条　审批机关对批准正式设立的民办学校，应当颁发办学许可证。民办学校取得办学许可证的，应当依法进行登记。
审批机关应当将批准设立的民办学校的名称和章程，自批准之日起20日内在本市主要媒体上予以公告。
期限余量 · 「自批准之日起20日内」
-/
def left_4028abcc612777930161281f706860e5 := remaining .day 20
theorem rule_4028abcc612777930161281f706860e5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281f706860e5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161281f706860e5 .day 19, left_4028abcc612777930161281f706860e5 .day 20, left_4028abcc612777930161281f706860e5 .day 21, left_4028abcc612777930161281f706860e5 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文
第二十四条　违反本条例第十九条第二项规定，工程施工单位擅自倾倒、抛撒或者堆放工程施工过程中产生的建筑污泥等建筑垃圾的，由园林和环境卫生行政主管部门责令改正，处十万元以上一百万元以下的罚款；有违法所得的，除依法应当退赔的外，应当予以没收。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081817b63b895017b8081c6676a65 := inBand 10000000 100000000
theorem rule_ff8081817b63b895017b8081c6676a65 (fen : Nat) :
    fine_ff8081817b63b895017b8081c6676a65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081817b63b895017b8081c6676a65 9999999, fine_ff8081817b63b895017b8081c6676a65 10000000, fine_ff8081817b63b895017b8081c6676a65 100000000, fine_ff8081817b63b895017b8081c6676a65 100000001) =
    (false, true, true, false) := by decide

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文
第八条　律师事务所、基层法律服务所应当自收到法律援助机构依法指派案件的通知之日起一日内，安排本所律师、基层法律服务工作者承办案件，并将承办人信息报送法律援助机构。律师事务所、基层法律服务所未在规定的时间内安排本所律师、基层法律服务工作者承办案件的，应当书面说明理由。
期限余量 · 「自收到法律援助机构依法指派案件的通知之日起一日内」
-/
def left_ff8081818e750bc6018ee4e22b49310e := remaining .day 1
theorem rule_ff8081818e750bc6018ee4e22b49310e (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018ee4e22b49310e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (left_ff8081818e750bc6018ee4e22b49310e .day 0, left_ff8081818e750bc6018ee4e22b49310e .day 1, left_ff8081818e750bc6018ee4e22b49310e .day 2, left_ff8081818e750bc6018ee4e22b49310e .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文
第三十七条　有下列行为之一的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款，并对其直接负责的主管人员和其他直接责任人员依法给予警告：
（一）违反本条例第十七条规定，餐饮场所的经营者未遵守相关消防安全规定的；
（二）违反本条例第三十二条规定，单位无正当理由拒不配合开展灭火救援预案演练工作的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181927f12760192b3e18d271ebb := inBand 100000 500000
theorem rule_ff808181927f12760192b3e18d271ebb (fen : Nat) :
    fine_ff808181927f12760192b3e18d271ebb fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f12760192b3e18d271ebb 99999, fine_ff808181927f12760192b3e18d271ebb 100000, fine_ff808181927f12760192b3e18d271ebb 500000, fine_ff808181927f12760192b3e18d271ebb 500001) =
    (false, true, true, false) := by decide

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文
第二十六条　擅自命名、挂牌市级湿地公园的，由林业行政管理部门责令限期改正，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_2c90e5b965c6ae130166af766e670880 := inBand 500000 2000000
theorem rule_2c90e5b965c6ae130166af766e670880 (fen : Nat) :
    fine_2c90e5b965c6ae130166af766e670880 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_2c90e5b965c6ae130166af766e670880 499999, fine_2c90e5b965c6ae130166af766e670880 500000, fine_2c90e5b965c6ae130166af766e670880 2000000, fine_2c90e5b965c6ae130166af766e670880 2000001) =
    (false, true, true, false) := by decide

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文
第十七条　违反本规定第十条规定，未经许可举办焰火晚会或者其他大型焰火燃放活动的，由公安部门责令停止燃放，对主办单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808081752b7d43017688821c1f14f3 := inBand 1000000 5000000
theorem rule_ff808081752b7d43017688821c1f14f3 (fen : Nat) :
    fine_ff808081752b7d43017688821c1f14f3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081752b7d43017688821c1f14f3 999999, fine_ff808081752b7d43017688821c1f14f3 1000000, fine_ff808081752b7d43017688821c1f14f3 5000000, fine_ff808081752b7d43017688821c1f14f3 5000001) =
    (false, true, true, false) := by decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文
第十八条　燃气用户有权就燃气收费、服务等事项向发展和改革行政主管部门、市场监督管理部门、燃气行政主管部门以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十五个工作日内及时予以处理，并将处理结果告知投诉用户。
期限余量 · 「自收到投诉之日起十五个工作日内」
-/
def left_ff80808177e75f880178fcb562b84ae5 := remaining .workday 15
theorem rule_ff80808177e75f880178fcb562b84ae5 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178fcb562b84ae5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80808177e75f880178fcb562b84ae5 .workday 14, left_ff80808177e75f880178fcb562b84ae5 .workday 15, left_ff80808177e75f880178fcb562b84ae5 .workday 16, left_ff80808177e75f880178fcb562b84ae5 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文
第四十六条　 违反本办法第二十六条第二款规定，不履行闲置空地的卫生管理工作职责，乱倒垃圾、乱搭乱建的，由城市管理行政执法部门责令限期改正；逾期不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127fd35d13e3d := inBand 200000 1000000
theorem rule_4028abcc61277793016127fd35d13e3d (fen : Nat) :
    fine_4028abcc61277793016127fd35d13e3d fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127fd35d13e3d 199999, fine_4028abcc61277793016127fd35d13e3d 200000, fine_4028abcc61277793016127fd35d13e3d 1000000, fine_4028abcc61277793016127fd35d13e3d 1000001) =
    (false, true, true, false) := by decide

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文
第三十四条　  单位违反本办法第十五条规定，擅自关闭、闲置或者拆除生活垃圾分类处置设施、场所的，由综合行政执法部门责令改正，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081817fd9862501803a6cf17258e3 := inBand 10000000 100000000
theorem rule_ff8081817fd9862501803a6cf17258e3 (fen : Nat) :
    fine_ff8081817fd9862501803a6cf17258e3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081817fd9862501803a6cf17258e3 9999999, fine_ff8081817fd9862501803a6cf17258e3 10000000, fine_ff8081817fd9862501803a6cf17258e3 100000000, fine_ff8081817fd9862501803a6cf17258e3 100000001) =
    (false, true, true, false) := by decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文
第十七条　本办法施行前购买的超标电动自行车，应当自本办法施行之日起90日内向市公安机关交通管理部门申请临时通行许可，由市公安机关交通管理部门参照本办法第十四条的规定登记，取得临时通行号牌和行驶证后，方可上道路行驶。
超标电动自行车的临时通行许可期限届满，临时通行号牌和行驶证，由市公安机关交通管理部门予以注销。
鼓励电动自行车生产企业、销售商，采用以旧换新、折价回购等方式回收超标电动自行车。
期限余量 · 「自本办法施行之日起90日内」
-/
def left_4028abcc612777930161286f9b112dbe := remaining .day 90
theorem rule_4028abcc612777930161286f9b112dbe (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286f9b112dbe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc612777930161286f9b112dbe .day 89, left_4028abcc612777930161286f9b112dbe .day 90, left_4028abcc612777930161286f9b112dbe .day 91, left_4028abcc612777930161286f9b112dbe .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文
第十七条　电梯维护保养单位发生变更的，电梯使用管理单位应当自变更之日起三十日内，持相关证明材料到特种设备检验机构办理电梯检验标志的相应变更手续。
期限余量 · 「自变更之日起三十日内」
-/
def left_2c90e5b96214c501016304dbea9d2693 := remaining .day 30
theorem rule_2c90e5b96214c501016304dbea9d2693 (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c501016304dbea9d2693 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96214c501016304dbea9d2693 .day 29, left_2c90e5b96214c501016304dbea9d2693 .day 30, left_2c90e5b96214c501016304dbea9d2693 .day 31, left_2c90e5b96214c501016304dbea9d2693 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文
第二十五条　从事病媒生物预防控制有偿服务的单位应当自取得营业执照之日起五个工作日内向市爱卫办备案。
期限余量 · 「自取得营业执照之日起五个工作日内」
-/
def left_ff808181842c261c01850fd61e4706a9 := remaining .workday 5
theorem rule_ff808181842c261c01850fd61e4706a9 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01850fd61e4706a9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181842c261c01850fd61e4706a9 .workday 4, left_ff808181842c261c01850fd61e4706a9 .workday 5, left_ff808181842c261c01850fd61e4706a9 .workday 6, left_ff808181842c261c01850fd61e4706a9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文
第十八条　利用财政性资金形成的归单位所有的职务科技成果，项目承担单位可以赋予科技成果完成人（团队）共同所有权或者长期使用权，但是可能影响国家安全、公共利益、社会稳定的除外。
项目承担单位应当自赋予科技成果完成人（团队）共同所有权或者长期使用权之日起十五日内，向项目主管部门备案。
赋予科技成果完成人（团队）职务科技成果长期使用权的，在使用期限内科技成果完成人（团队）可以依法将科技成果使用权许可他人实施。
期限余量 · 「自赋予科技成果完成人（团队）共同所有权或者长期使用权之日起十五日内」
-/
def left_ff808181927f0e7b0193ddccc1a40e4c := remaining .day 15
theorem rule_ff808181927f0e7b0193ddccc1a40e4c (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193ddccc1a40e4c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0193ddccc1a40e4c .day 14, left_ff808181927f0e7b0193ddccc1a40e4c .day 15, left_ff808181927f0e7b0193ddccc1a40e4c .day 16, left_ff808181927f0e7b0193ddccc1a40e4c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文
第二十一条　违反本规定第十七条第二项、第四项规定的，由生态环境保护行政主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，生态环境保护行政主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本规定第十七条第三项规定的，由城市管理综合行政执法部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，城市管理综合行政执法部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
违反本规定第十七条第五项规定的，由生态环境保护行政主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本规定第十七条第六项规定的，由城镇排水行政主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下的罚款；对个人处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本规定第十七条第八项规定的，由渔业行政主管部门或者其所属的渔政监督管理机构没收渔获物和违法所得，处五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
违反本规定第十七条第九项规定，惊吓鸟类，捡拾鸟蛋，毁巢，干扰鸟类觅食、繁殖的，由林业行政主管部门责令停止违法行为，根据情节轻重，处二百元以上二千元以下的罚款。
违反本规定第十七条第十一项规定的，由城市管理综合行政执法部门处擅自采摘果实价值三倍的罚款；有违法所得的，没收违法所得。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_4028abcc612777930161282b2a256e22 := inBand 2000000 10000000
theorem rule_4028abcc612777930161282b2a256e22 (fen : Nat) :
    fine_4028abcc612777930161282b2a256e22 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161282b2a256e22 1999999, fine_4028abcc612777930161282b2a256e22 2000000, fine_4028abcc612777930161282b2a256e22 10000000, fine_4028abcc612777930161282b2a256e22 10000001) =
    (false, true, true, false) := by decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文
第十一条　市、区人民政府应当建立违法建筑信息共享机制，利用违法建筑监控系统、城市网格化管理信息系统、城市管理视频监控、卫星遥感监测、电子政务网络、城市基础地理信息系统等技术手段和信息资源，实现部门之间的信息互通共享。
城管执法部门应当将立案的违法建筑及查处情况在本部门网站上公布。
规划部门应当及时公布经依法批准的城乡规划和规划许可信息，在放线、验线和规划核实等日常规划管理工作中发现违法建设行为的，应当于3个工作日内函告城管执法部门。
住建部门应当及时公布施工许可项目，发现不按照经审查合格的施工图设计文件进行施工的行为，应当于3个工作日内函告城管执法部门。
城管执法部门需要查询、复制与违法建筑有关的资料的，相关职能部门应当在3个工作日内无偿提供；在防控和处置违法建筑工作中需要相关职能部门提供专业认定意见的，相关职能部门应当自收到协助函件之日起7个工作日内出具明确的专业认定意见并附相关依据。情况复杂不能按时提供的，相关职能部门应当以书面形式说明理由并明确答复期限。
期限余量 · 「自收到协助函件之日起7个工作日内」
-/
def left_4028abcc612777930161280df4624e63 := remaining .workday 7
theorem rule_4028abcc612777930161280df4624e63 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280df4624e63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc612777930161280df4624e63 .workday 6, left_4028abcc612777930161280df4624e63 .workday 7, left_4028abcc612777930161280df4624e63 .workday 8, left_4028abcc612777930161280df4624e63 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文
第八条　在进行建设工程、农业生产或者其他作业中，单位或者个人发现疑似革命历史文化遗存的，应当立即停止建设或者生产活动，及时保护现场并报告退役军人事务、旅游和文化主管部门。退役军人事务、旅游和文化主管部门接到报告后，应当在二十四个小时内到达现场，并在七日内提出处理意见。
期限余量 · 「七日内」
-/
def left_ff808181927f0e7b019665add2053d7a := remaining .day 7
theorem rule_ff808181927f0e7b019665add2053d7a (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019665add2053d7a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f0e7b019665add2053d7a .day 6, left_ff808181927f0e7b019665add2053d7a .day 7, left_ff808181927f0e7b019665add2053d7a .day 8, left_ff808181927f0e7b019665add2053d7a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文
第二十六条　违反本规定第七条第二款规定，损毁、涂改或者擅自移动龙塘饮用水水源保护区及准保护区地理界标、宣传牌、警示标志、隔离防护设施的，由生态环境保护行政主管部门责令改正，处一千元以上五千元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_2c90e5bb681ce12801682cea087a0696 := inBand 100000 500000
theorem rule_2c90e5bb681ce12801682cea087a0696 (fen : Nat) :
    fine_2c90e5bb681ce12801682cea087a0696 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5bb681ce12801682cea087a0696 99999, fine_2c90e5bb681ce12801682cea087a0696 100000, fine_2c90e5bb681ce12801682cea087a0696 500000, fine_2c90e5bb681ce12801682cea087a0696 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
