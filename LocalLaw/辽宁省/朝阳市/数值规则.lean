import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文
第五十九条　地方性法规经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。公告应当载明该地方性法规的制定机关、批准机关，通过、批准和施行日期。
地方性法规公布后，应当在十个工作日内在常务委员会公报、朝阳人大网以及《朝阳日报》上刊载。
在常务委员会公报上刊载的地方性法规文本为标准文本。
期限余量 · 「十个工作日内」
-/
def left_2c90e5b96a292396016a8c4331f308bd := remaining .workday 10
theorem rule_2c90e5b96a292396016a8c4331f308bd (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016a8c4331f308bd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5b96a292396016a8c4331f308bd .workday 9, left_2c90e5b96a292396016a8c4331f308bd .workday 10, left_2c90e5b96a292396016a8c4331f308bd .workday 11, left_2c90e5b96a292396016a8c4331f308bd .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文
第十四条　尚未列入保护名录，市、县（市）区人民政府初步确认具有保护价值的，应当确定为预先保护对象，并自确定之日起十个工作日内向所有权人、使用权人发出预先保护通知，书面告知其应当采取的保护措施。
预先保护期为六个月，自发出预先保护通知书之日起开始计算。预先保护期满未被列入保护名录的，预先保护措施失效。
因预先保护对有关单位或者个人的合法权益造成损失的，市、县（市）区人民政府应当依法给予补偿。
期限余量 · 「自确定之日起十个工作日内」
-/
def left_ff808181927f12760196b45203c35d48 := remaining .workday 10
theorem rule_ff808181927f12760196b45203c35d48 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196b45203c35d48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f12760196b45203c35d48 .workday 9, left_ff808181927f12760196b45203c35d48 .workday 10, left_ff808181927f12760196b45203c35d48 .workday 11, left_ff808181927f12760196b45203c35d48 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文
第十四条　供热单位不得擅自停业、歇业。确需停业或者歇业的，供热单位应当在供热期开始六个月前向市供热主管部门提出申请。市供热主管部门应当自收到申请之日起二十日内作出是否批准的决定。准予停业或者歇业的，应当撤回供热经营许可证，并对供热范围内的热用户用热作出妥善安排；不准予停业或者歇业的，应当书面说明理由。
供热单位转让供热设施经营权的，应当向市供热主管部门提出申请，经批准后，方可按照法律法规有关规定办理转让手续；转让方与受让方应当签订转让协议，并报市供热主管部门备案。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff808181927f0e7b01943f7ab1384c68 := remaining .day 20
theorem rule_ff808181927f0e7b01943f7ab1384c68 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01943f7ab1384c68 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f0e7b01943f7ab1384c68 .day 19, left_ff808181927f0e7b01943f7ab1384c68 .day 20, left_ff808181927f0e7b01943f7ab1384c68 .day 21, left_ff808181927f0e7b01943f7ab1384c68 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文
第二十一条　经营性公共停车场变更登记事项或者注销登记的，经营者应当自变更登记事项或者注销登记之日起十日内，向原备案机关办理变更或者注销备案手续。
期限余量 · 「自变更登记事项或者注销登记之日起十日内」
-/
def left_ff808181813cac0801814b8df7fa4972 := remaining .day 10
theorem rule_ff808181813cac0801814b8df7fa4972 (used : Nat) :
    (∃ r : Int, left_ff808181813cac0801814b8df7fa4972 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181813cac0801814b8df7fa4972 .day 9, left_ff808181813cac0801814b8df7fa4972 .day 10, left_ff808181813cac0801814b8df7fa4972 .day 11, left_ff808181813cac0801814b8df7fa4972 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文
第十条　建设项目附属绿化工程应当纳入建设工程竣工验收范围。组织建设项目竣工验收的单位，应当通知城市绿化行政主管部门参加验收。附属绿化工程经验收合格后方可交付使用。
建设单位应当自验收合格之日起十五个工作日内将附属绿化工程的竣工验收资料报送城市绿化行政主管部门备案。有关资料应当纳入城镇建设档案进行管理。
期限余量 · 「自验收合格之日起十五个工作日内」
-/
def left_ff8080816fbc57c101710fb5acd513f3 := remaining .workday 15
theorem rule_ff8080816fbc57c101710fb5acd513f3 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c101710fb5acd513f3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8080816fbc57c101710fb5acd513f3 .workday 14, left_ff8080816fbc57c101710fb5acd513f3 .workday 15, left_ff8080816fbc57c101710fb5acd513f3 .workday 16, left_ff8080816fbc57c101710fb5acd513f3 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第十八条　大型户外广告设施设置许可有效期不得超过五年。
大型户外广告设施设置许可有效期届满需要继续设置的，设置人应当在有效期届满十日前向市城市管理综合行政执法部门申请办理延期手续，市城市管理综合行政执法部门应当在有效期届满前作出是否准予延续的决定；未按照规定申请延续或者申请延续未获得批准的，设置人应当自有效期届满之日起二十日内拆除，并恢复原状。有效期满后不再设置的，设置者应当在期满后十日内自行拆除，并恢复原状。
临时性大型户外广告设施设置期限不得超过活动截止日期，且最长不得超过三十日。
期限余量 · 「自有效期届满之日起二十日内」
-/
def left_ff8081817e9b236f017efc2354165ac3 := remaining .day 20
theorem rule_ff8081817e9b236f017efc2354165ac3 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b236f017efc2354165ac3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817e9b236f017efc2354165ac3 .day 19, left_ff8081817e9b236f017efc2354165ac3 .day 20, left_ff8081817e9b236f017efc2354165ac3 .day 21, left_ff8081817e9b236f017efc2354165ac3 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文
第三十一条　违反本条例规定，有下列行为之一的，由城市管理行政执法部门予以处罚：
（一）随地吐痰、便溺，乱扔瓜果皮核、纸屑、烟蒂、包装袋等废弃物的，责令其纠正违法行为、采取补救措施外，可以并处警告、二十元罚款；
（二）在城市建（构）筑物以及城市道路、护栏、路牌、电线杆等公共设施、树木、居住区墙面、楼道等处刻画、涂写或者擅自张挂、张贴宣传品等的，责令其纠正违法行为、采取补救措施外，可以并处警告、一百元以上一千元以下罚款；
（三）在商业活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传的，责令改正，处五千元以上五万元以下罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181844230ec01847a12edb72ef0 := inBand 10000 100000
theorem rule_ff808181844230ec01847a12edb72ef0 (fen : Nat) :
    fine_ff808181844230ec01847a12edb72ef0 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181844230ec01847a12edb72ef0 9999, fine_ff808181844230ec01847a12edb72ef0 10000, fine_ff808181844230ec01847a12edb72ef0 100000, fine_ff808181844230ec01847a12edb72ef0 100001) =
    (false, true, true, false) := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文
第三十三条　违反本条例规定，未在指定的地点分类投放生活垃圾的，由市、县（市）区环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0bda8ef6a7dd8 := inBand 5000000 50000000
theorem rule_ff8081819ff54ab801a0bda8ef6a7dd8 (fen : Nat) :
    fine_ff8081819ff54ab801a0bda8ef6a7dd8 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0bda8ef6a7dd8 4999999, fine_ff8081819ff54ab801a0bda8ef6a7dd8 5000000, fine_ff8081819ff54ab801a0bda8ef6a7dd8 50000000, fine_ff8081819ff54ab801a0bda8ef6a7dd8 50000001) =
    (false, true, true, false) := by decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文
第二十九条　违反本条例规定，未按照规定计提矿山地质环境治理恢复基金的，由市、县人民政府自然资源主管部门责令限期计提；逾期不计提的，处一万元以上三万元以下的罚款。颁发采矿许可证的自然资源主管部门不得通过其采矿活动年度报告，不受理其采矿权延续变更申请。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081818c24e05b018c61ee223629ca := inBand 1000000 3000000
theorem rule_ff8081818c24e05b018c61ee223629ca (fen : Nat) :
    fine_ff8081818c24e05b018c61ee223629ca fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c24e05b018c61ee223629ca 999999, fine_ff8081818c24e05b018c61ee223629ca 1000000, fine_ff8081818c24e05b018c61ee223629ca 3000000, fine_ff8081818c24e05b018c61ee223629ca 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
