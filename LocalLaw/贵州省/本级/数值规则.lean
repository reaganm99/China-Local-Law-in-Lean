import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文
第二十三条　专利侵权纠纷处理过程中，专利权无效宣告请求被国家知识产权局专利复审委员会受理的，被请求人可以凭受理证明向处理专利侵权纠纷的专利管理部门申请中止处理。
专利管理部门应当自收到申请书及有关材料之日起5日内作出是否中止处理的决定。
有下列情形之一的，专利管理部门可以不中止处理：
（一）请求宣告专利权无效的理由明显不成立或者提交的证据材料明显不充分的；
（二）被请求人所实施的技术或者设计属于现有技术或者设计的；
（三）被请求人所实施的技术或者设计明显不属于涉案专利权保护范围的；
（四）专利管理部门认为不应当中止处理的其他情形。
专利权被宣告全部无效的，专利管理部门应当终止处理。
期限余量 · 「自收到申请书及有关材料之日起5日内」
-/
def left_ff808181927f0931019300efff5468db := remaining .day 5
theorem rule_ff808181927f0931019300efff5468db (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019300efff5468db .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f0931019300efff5468db .day 4, left_ff808181927f0931019300efff5468db .day 5, left_ff808181927f0931019300efff5468db .day 6, left_ff808181927f0931019300efff5468db .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文
第七十条　违反本条例规定，中药材种植养殖过程中使用剧毒、高毒、高残留农药，超标准或者违法使用农药、化肥等农业投入品，尚不构成犯罪的，由县级以上人民政府农业农村主管部门责令改正，对单位处5万元以上10万元以下罚款，对个人处1万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff8081817cdd4739017ce90eaf523627 := inBand 5000000 10000000
theorem rule_ff8081817cdd4739017ce90eaf523627 (fen : Nat) :
    fine_ff8081817cdd4739017ce90eaf523627 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817cdd4739017ce90eaf523627 4999999, fine_ff8081817cdd4739017ce90eaf523627 5000000, fine_ff8081817cdd4739017ce90eaf523627 10000000, fine_ff8081817cdd4739017ce90eaf523627 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文
第三十四条　参加政府采购活动的中小企业，应当按照国家规定提供表明其为中型、小型或者微型企业的声明函。任何单位和个人不得要求供应商提供中小企业声明函之外的中小企业身份证明文件。
政府采购监督检查和投诉处理中涉及对中小企业的认定，由企业住所或者主要经营场所所在地的县级人民政府工业和信息化主管部门负责。工业和信息化主管部门应当在收到财政部门或者有关招标投标行政监督部门关于协助开展中小企业认定函后七个工作日内作出书面答复。
期限余量 · 「七个工作日内」
-/
def left_ff8081819aedd63e019b11d43b36022b := remaining .workday 7
theorem rule_ff8081819aedd63e019b11d43b36022b (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b11d43b36022b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819aedd63e019b11d43b36022b .workday 6, left_ff8081819aedd63e019b11d43b36022b .workday 7, left_ff8081819aedd63e019b11d43b36022b .workday 8, left_ff8081819aedd63e019b11d43b36022b .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文
第八十二条　违反本条例第三十七条规定，煤炭采选企业生产污水未经处理达标直接排放的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05aeb1f105135 := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a05aeb1f105135 (fen : Nat) :
    fine_ff8081819ff54ab801a05aeb1f105135 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05aeb1f105135 9999999, fine_ff8081819ff54ab801a05aeb1f105135 10000000, fine_ff8081819ff54ab801a05aeb1f105135 100000000, fine_ff8081819ff54ab801a05aeb1f105135 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文
第六十七条　试验检测单位出具虚假的试验检测数据或者结果的，处以五万元以上十万元以下罚款，依法吊销其试验检测等级证书；对具有执业资格的直接责任人员，提请相关部门吊销其资格证书。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081818d0c9751018d1166455e116b := inBand 5000000 10000000
theorem rule_ff8081818d0c9751018d1166455e116b (fen : Nat) :
    fine_ff8081818d0c9751018d1166455e116b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818d0c9751018d1166455e116b 4999999, fine_ff8081818d0c9751018d1166455e116b 5000000, fine_ff8081818d0c9751018d1166455e116b 10000000, fine_ff8081818d0c9751018d1166455e116b 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文
第二十四条　市场监督管理部门在查处产品质量违法行为的过程中，有权向有关单位和个人调查与违法行为有关的活动，查阅、复制有关的发票、帐册、凭证、文件、业务函电等材料。
在违法嫌疑产品或者证据可能灭失或者以后难以取得的情况下，经行政机关负责人批准，可以对有关物品依法先行登记保存，并应当在七日内及时作出处理决定，在此期间，当事人或者有关人员不得销毁或者转移证据。
期限余量 · 「七日内」
-/
def left_ff8081818d0c93b6018d116d316f1cce := remaining .day 7
theorem rule_ff8081818d0c93b6018d116d316f1cce (used : Nat) :
    (∃ r : Int, left_ff8081818d0c93b6018d116d316f1cce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818d0c93b6018d116d316f1cce .day 6, left_ff8081818d0c93b6018d116d316f1cce .day 7, left_ff8081818d0c93b6018d116d316f1cce .day 8, left_ff8081818d0c93b6018d116d316f1cce .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文
第十七条　经营性人力资源服务机构变更名称、场所、法定代表人或者终止经营活动的，应当自变更登记或者注销登记办理完毕之日起15日内，书面报告所在地县级以上人民政府人力资源社会保障行政部门。
期限余量 · 「自变更登记或者注销登记办理完毕之日起15日内」
-/
def left_ff808181927f1276019300d018134719 := remaining .day 15
theorem rule_ff808181927f1276019300d018134719 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019300d018134719 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f1276019300d018134719 .day 14, left_ff808181927f1276019300d018134719 .day 15, left_ff808181927f1276019300d018134719 .day 16, left_ff808181927f1276019300d018134719 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文
第二十七条　违反本条例第十四条第一款规定的，由县级以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可处以5万元以下罚款；造成损失的，依法承担赔偿责任。
违反第十四条第二款规定的，由县级以上气象主管机构责令限期改正，予以警告，并可处以1000元以上1万元以下罚款；情节严重的，并处以1万元以上5万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_4028abcc6127779301612828a0f36b6f := inBand 100000 1000000
theorem rule_4028abcc6127779301612828a0f36b6f (fen : Nat) :
    fine_4028abcc6127779301612828a0f36b6f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612828a0f36b6f 99999, fine_4028abcc6127779301612828a0f36b6f 100000, fine_4028abcc6127779301612828a0f36b6f 1000000, fine_4028abcc6127779301612828a0f36b6f 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文
第二十四条　承办单位收到建议后,应当及时研究。对不属于本单位职责范围内的建议,应当在收到之日起10日内,向交办机构说明情况,经交办机构同意后退回,不得滞留、延误和自行转办。
期限余量 · 「10日内」
-/
def left_ff8081818364da140183b6b58e3d5b4a := remaining .day 10
theorem rule_ff8081818364da140183b6b58e3d5b4a (used : Nat) :
    (∃ r : Int, left_ff8081818364da140183b6b58e3d5b4a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818364da140183b6b58e3d5b4a .day 9, left_ff8081818364da140183b6b58e3d5b4a .day 10, left_ff8081818364da140183b6b58e3d5b4a .day 11, left_ff8081818364da140183b6b58e3d5b4a .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文
第四十七条　常务委员会通过的地方性法规和省人民代表大会代表选举、补选、辞职、罢免等事项及其他事项，由常务委员会发布公告予以公布。
常务委员会通过的决议、决定和人事任免及其他事项，由常务委员会予以公布。
本条规定的公告、决定、决议及人事任免等应当于通过后次日在贵州日报刊载。常务委员会通过的地方性法规应当于通过后15日内在贵州日报刊载。
期限余量 · 「15日内」
-/
def left_ff80818194a5cf2901958ecc16107124 := remaining .day 15
theorem rule_ff80818194a5cf2901958ecc16107124 (used : Nat) :
    (∃ r : Int, left_ff80818194a5cf2901958ecc16107124 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818194a5cf2901958ecc16107124 .day 14, left_ff80818194a5cf2901958ecc16107124 .day 15, left_ff80818194a5cf2901958ecc16107124 .day 16, left_ff80818194a5cf2901958ecc16107124 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文
第三十八条　人民调解委员会调解纠纷，一般自受理之日起30日内调结。
因特殊情况需要延长调解期限的，人民调解委员会和当事人可以约定延长的期限；不能约定延长期限或者超过约定期限仍未达成调解协议的，视为调解不成。
法律、法规对调解期限另有规定的，从其规定。
期限余量 · 「自受理之日起30日内」
-/
def left_ff80808177e75f8801783f10bada558c := remaining .day 30
theorem rule_ff80808177e75f8801783f10bada558c (used : Nat) :
    (∃ r : Int, left_ff80808177e75f8801783f10bada558c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e75f8801783f10bada558c .day 29, left_ff80808177e75f8801783f10bada558c .day 30, left_ff80808177e75f8801783f10bada558c .day 31, left_ff80808177e75f8801783f10bada558c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文
第十一条　县或者市、州人民防空主管部门应当对防空地下室建筑项目、设计进行审核。
建设单位应当向工程所在地的县或者市、州人民防空主管部门提出申请，人民防空主管部门应当自收到申请之日起15日内作出是否批准的决定。决定批准的，向申请人出具批准文件；决定不予批准的，应当书面通知申请人，并说明理由。
未经人民防空主管部门审核批准，有关部门不得办理工程建设手续。
期限余量 · 「自收到申请之日起15日内」
-/
def left_ff808181927f0e7b019300d8484d06d4 := remaining .day 15
theorem rule_ff808181927f0e7b019300d8484d06d4 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019300d8484d06d4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b019300d8484d06d4 .day 14, left_ff808181927f0e7b019300d8484d06d4 .day 15, left_ff808181927f0e7b019300d8484d06d4 .day 16, left_ff808181927f0e7b019300d8484d06d4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文
第十五条　属于政府指导价、政府定价范围内的商品价格和服务收费，行业主管部门、行业协会、消费者协会或者经营者，可以向有定价权的政府部门书面申请制定或者调整价格。有定价权的政府部门应当自收到申请之日起30日内作出答复。
期限余量 · 「自收到申请之日起30日内」
-/
def left_4028abcc612777930161288eac2c44fd := remaining .day 30
theorem rule_4028abcc612777930161288eac2c44fd (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288eac2c44fd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161288eac2c44fd .day 29, left_4028abcc612777930161288eac2c44fd .day 30, left_4028abcc612777930161288eac2c44fd .day 31, left_4028abcc612777930161288eac2c44fd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文
第三十六条　工资集体合同在履行过程中发生争议，经协商不能解决的，职工和企业可以依法向当地劳动争议仲裁机构申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起15日内向人民法院提起诉讼。
期限余量 · 「自收到仲裁裁决书之日起15日内」
-/
def left_4028abcc612777930161280aa1814be0 := remaining .day 15
theorem rule_4028abcc612777930161280aa1814be0 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280aa1814be0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280aa1814be0 .day 14, left_4028abcc612777930161280aa1814be0 .day 15, left_4028abcc612777930161280aa1814be0 .day 16, left_4028abcc612777930161280aa1814be0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文
第二十七条　因履行集体合同发生的争议，双方协商不能解决的，任何一方可以依法向劳动争议仲裁委员会申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起15日内向人民法院提起诉讼。
期限余量 · 「自收到仲裁裁决书之日起15日内」
-/
def left_4028abcc61277793016127c708ff07df := remaining .day 15
theorem rule_4028abcc61277793016127c708ff07df (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c708ff07df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c708ff07df .day 14, left_4028abcc61277793016127c708ff07df .day 15, left_4028abcc61277793016127c708ff07df .day 16, left_4028abcc61277793016127c708ff07df .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文
第十八条　县级以上人民政府优化营商环境工作主管部门应当建立健全优化营商环境投诉处理机制，畅通快速处理渠道。任何单位和个人可以通过12345政务服务便民热线、一体化在线政务服务平台等对有关营商环境方面的问题举报、投诉。
县级以上人民政府优化营商环境工作主管部门应当在受理营商环境投诉之日起一日内将投诉事项交相关单位承办，一般事项五日内办结，疑难事项十五日内办结。承办单位职责范围内难以处理的重大疑难事项，应当报请同级人民政府召开优化营商环境联席会议协调处理并及时向举报投诉人反馈处理意见。
期限余量 · 「一日内」
-/
def left_ff808181927f12760192b32bc3fc1a15 := remaining .day 1
theorem rule_ff808181927f12760192b32bc3fc1a15 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192b32bc3fc1a15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (left_ff808181927f12760192b32bc3fc1a15 .day 0, left_ff808181927f12760192b32bc3fc1a15 .day 1, left_ff808181927f12760192b32bc3fc1a15 .day 2, left_ff808181927f12760192b32bc3fc1a15 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文
第十三条　县级人民政府应当自传统村落保护和发展规划批准之日起三十日内，在门户网站和传统村落所在地公布，并报省人民政府住房和城乡建设行政主管部门备案。
依法批准的传统村落保护和发展规划不得擅自修改；确需修改的，按照原批准程序执行。
期限余量 · 「自传统村落保护和发展规划批准之日起三十日内」
-/
def left_ff8081819ff541ea01a05aef128c5fb6 := remaining .day 30
theorem rule_ff8081819ff541ea01a05aef128c5fb6 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a05aef128c5fb6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff541ea01a05aef128c5fb6 .day 29, left_ff8081819ff541ea01a05aef128c5fb6 .day 30, left_ff8081819ff541ea01a05aef128c5fb6 .day 31, left_ff8081819ff541ea01a05aef128c5fb6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文
第三十条　违反本条例第十七条第二款规定的，由县级以上人民政府卫生行政部门给予警告，责令限期改正；逾期不改的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff808181927f12760192b32183a81977 := inBand 50000 100000
theorem rule_ff808181927f12760192b32183a81977 (fen : Nat) :
    fine_ff808181927f12760192b32183a81977 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808181927f12760192b32183a81977 49999, fine_ff808181927f12760192b32183a81977 50000, fine_ff808181927f12760192b32183a81977 100000, fine_ff808181927f12760192b32183a81977 100001) =
    (false, true, true, false) := by decide

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文
第四十二条　违反本条例第二十一条第一款规定，未经验收或者验收不合格的信息化工程投入使用的，责令限期改正，可以处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebf23b98e3f2a := inBand 500000 5000000
theorem rule_ff8080816eb1afb8016ebf23b98e3f2a (fen : Nat) :
    fine_ff8080816eb1afb8016ebf23b98e3f2a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf23b98e3f2a 499999, fine_ff8080816eb1afb8016ebf23b98e3f2a 500000, fine_ff8080816eb1afb8016ebf23b98e3f2a 5000000, fine_ff8080816eb1afb8016ebf23b98e3f2a 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文
第四十四条　违反本条例第二十一条规定的，由通信主管部门责令改正，处以1万元以上10万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff80818186266fdc01862ef624fb2471 := inBand 1000000 10000000
theorem rule_ff80818186266fdc01862ef624fb2471 (fen : Nat) :
    fine_ff80818186266fdc01862ef624fb2471 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818186266fdc01862ef624fb2471 999999, fine_ff80818186266fdc01862ef624fb2471 1000000, fine_ff80818186266fdc01862ef624fb2471 10000000, fine_ff80818186266fdc01862ef624fb2471 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文
第三十条　省内的出版单位应当自正式出版物发行之日起30日内，将正式出版物不低于2册（件）向省公共图书馆和所在地公共图书馆交存。
鼓励公民、法人和其他组织向公共图书馆捐赠正式出版物或者编印的内部资料。鼓励公民捐赠有价值的手稿及其他文献信息。公共图书馆受赠的，应当出具捐赠凭证。
期限余量 · 「自正式出版物发行之日起30日内」
-/
def left_ff80808177e75f88017842d084025a94 := remaining .day 30
theorem rule_ff80808177e75f88017842d084025a94 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017842d084025a94 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e75f88017842d084025a94 .day 29, left_ff80808177e75f88017842d084025a94 .day 30, left_ff80808177e75f88017842d084025a94 .day 31, left_ff80808177e75f88017842d084025a94 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文
第二十五条　公证机构办理招标投标、开奖、拍卖等公证事项，承办公证员应当亲临现场监督，对其真实性、合法性予以审查核实。对真实、合法的，当场宣读公证词，并在7日内作成公证书发给当事人。该公证证明从宣读之日起生效。
在前款活动中，公证员发现当事人有弄虚作假、违反活动规则或者违法行为的，应当当场责令当事人予以改正；拒不改正的，应当拒绝公证。
期限余量 · 「7日内」
-/
def left_ff8081818364d9f60183c631ad976919 := remaining .day 7
theorem rule_ff8081818364d9f60183c631ad976919 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9f60183c631ad976919 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818364d9f60183c631ad976919 .day 6, left_ff8081818364d9f60183c631ad976919 .day 7, left_ff8081818364d9f60183c631ad976919 .day 8, left_ff8081818364d9f60183c631ad976919 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文
第二十六条　从公路用地外缘起高速公路不少于三十米、国道不少于二十米、省道不少于十五米、县道不少于十米、乡道不少于五米的区域为公路建筑控制区范围。公路弯道内侧、互通立交以及平面交叉道口的建筑控制区范围根据安全视距等要求确定。
公路建筑控制区范围由公路沿线县级以上人民政府划定并公告，新建、改建、扩建公路的建筑控制区范围，应当自公路初步设计批准之日起三十日内划定并公告。
公路沿线县级以上人民政府尚未划定公路建筑控制区范围的，公路管理机构按照本条规定的最低标准进行管理。
期限余量 · 「自公路初步设计批准之日起三十日内」
-/
def left_ff8081818d0c93b6018d1168d41d1c8a := remaining .day 30
theorem rule_ff8081818d0c93b6018d1168d41d1c8a (used : Nat) :
    (∃ r : Int, left_ff8081818d0c93b6018d1168d41d1c8a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d0c93b6018d1168d41d1c8a .day 29, left_ff8081818d0c93b6018d1168d41d1c8a .day 30, left_ff8081818d0c93b6018d1168d41d1c8a .day 31, left_ff8081818d0c93b6018d1168d41d1c8a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文
第四十一条　设立养老机构，应当依法办理登记等相关手续，并自登记之日起10个工作日内向所在地县级人民政府民政部门备案。设立医养结合机构还应当依法向所在地卫生健康部门登记备案或者申请审批。
期限余量 · 「自登记之日起10个工作日内」
-/
def left_ff8081817e9b236f017eee2c889f2d75 := remaining .workday 10
theorem rule_ff8081817e9b236f017eee2c889f2d75 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b236f017eee2c889f2d75 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817e9b236f017eee2c889f2d75 .workday 9, left_ff8081817e9b236f017eee2c889f2d75 .workday 10, left_ff8081817e9b236f017eee2c889f2d75 .workday 11, left_ff8081817e9b236f017eee2c889f2d75 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文
第三十二条　违反本条例第二十六条规定的，由县级以上人民政府农业机械化主管部门责令改正，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818d0c98f0018d116da97d165e := inBand 10000 50000
theorem rule_ff8081818d0c98f0018d116da97d165e (fen : Nat) :
    fine_ff8081818d0c98f0018d116da97d165e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818d0c98f0018d116da97d165e 9999, fine_ff8081818d0c98f0018d116da97d165e 10000, fine_ff8081818d0c98f0018d116da97d165e 50000, fine_ff8081818d0c98f0018d116da97d165e 50001) =
    (false, true, true, false) := by decide

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文
第三十四条　违反本条例第二十三条规定的，由市场监管部门或者农业行政主管部门责令改正；逾期不改的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818d0c98f0018d116d92c01657 := inBand 50000 200000
theorem rule_ff8081818d0c98f0018d116d92c01657 (fen : Nat) :
    fine_ff8081818d0c98f0018d116d92c01657 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818d0c98f0018d116d92c01657 49999, fine_ff8081818d0c98f0018d116d92c01657 50000, fine_ff8081818d0c98f0018d116d92c01657 200000, fine_ff8081818d0c98f0018d116d92c01657 200001) =
    (false, true, true, false) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文
第五十六条　违反本条例第十条第二款规定，破坏或者擅自移动保护标志的，由当地县级人民政府农业农村主管部门责令停止违法行为，并可处以五百元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181927f0e7b0192b329dd15761e := inBand 50000 500000
theorem rule_ff808181927f0e7b0192b329dd15761e (fen : Nat) :
    fine_ff808181927f0e7b0192b329dd15761e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181927f0e7b0192b329dd15761e 49999, fine_ff808181927f0e7b0192b329dd15761e 50000, fine_ff808181927f0e7b0192b329dd15761e 500000, fine_ff808181927f0e7b0192b329dd15761e 500001) =
    (false, true, true, false) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文
第三十六条　用水户应当按照供用水合同约定支付水费，逾期未支付水费的，供水单位可以催告；自催告之日起六十日内仍不支付的，在事先通知该用水户和不损害其他用水户权益的前提下，供水单位可以中止供水。
被中止供水的用水户按照供用水合同支付水费后，供水单位应当在十二小时内恢复供水。
期限余量 · 「自催告之日起六十日内」
-/
def left_ff8081818e750bc6018ecabc3a2d3867 := remaining .day 60
theorem rule_ff8081818e750bc6018ecabc3a2d3867 (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018ecabc3a2d3867 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818e750bc6018ecabc3a2d3867 .day 59, left_ff8081818e750bc6018ecabc3a2d3867 .day 60, left_ff8081818e750bc6018ecabc3a2d3867 .day 61, left_ff8081818e750bc6018ecabc3a2d3867 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文
第二十四条　集体资产的日常管理和集体经济的年终收益分配，应当进行年度审计，并在审计结束后30日内向集体经济组织成员或者村民通报审计结果。
对集体资产经营单位的主要负责人进行离任审计，审计时间不得超过30日。
期限余量 · 「30日内」
-/
def left_4028abcc61277793016127fd675a3e69 := remaining .day 30
theorem rule_4028abcc61277793016127fd675a3e69 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fd675a3e69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fd675a3e69 .day 29, left_4028abcc61277793016127fd675a3e69 .day 30, left_4028abcc61277793016127fd675a3e69 .day 31, left_4028abcc61277793016127fd675a3e69 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文
第四十一条　违反本条例第三十二条规定的，由县级以上人民政府农业农村主管部门责令改正，处以3000元以上3万元以下罚款。
罚款区间 · 「3000元以上3万元以下罚款」
-/
def fine_ff8081818364d9f60183b66b9aac09c8 := inBand 300000 3000000
theorem rule_ff8081818364d9f60183b66b9aac09c8 (fen : Nat) :
    fine_ff8081818364d9f60183b66b9aac09c8 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818364d9f60183b66b9aac09c8 299999, fine_ff8081818364d9f60183b66b9aac09c8 300000, fine_ff8081818364d9f60183b66b9aac09c8 3000000, fine_ff8081818364d9f60183b66b9aac09c8 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文
第二十条　有下列情形之一的，由县级以上人民政府侨务行政主管部门或者其他有关部门视情节轻重分别给予处罚:
（一）违反本条例第四条第一款规定，受赠人劝募、摊派的，责令退还，并处以警告;以捐赠为名从事营利活动的，责令停止，没收非法所得，并处以非法所得1倍以上3倍以下罚款；
（二）违反本条例第四条第三款规定，受赠人接受捐赠不符合法律、法规的规定，或者损害社会公共利益和他人的合法权益的，处以警告或者3000元以上1万元以下罚款;
（三）违反本条例第八条规定，受赠人未征得捐赠人同意，擅自改变捐赠财产的性质、用途的，责令改正，处以警告；拒不改正的，经征求捐赠人的意见，由县级以上人民政府将捐赠财产交由与其捐赠宗旨相同或者相似的公益性社会团体或者公益性非营利的事业单位管理;
（四）违反本条例第十条规定，未定期向政府有关部门报告捐赠财产的使用、管理情况的，处以警告；
（五）擅自拆除华侨捐赠项目留名纪念标志，更改项目工程名称的，责令限期改正；逾期不改正的，处以3000元以下罚款。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127c36226043e := inBand 300000 1000000
theorem rule_4028abcc61277793016127c36226043e (fen : Nat) :
    fine_4028abcc61277793016127c36226043e fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c36226043e 299999, fine_4028abcc61277793016127c36226043e 300000, fine_4028abcc61277793016127c36226043e 1000000, fine_4028abcc61277793016127c36226043e 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文
第二十三条　经营者违反本条例第十四条规定进行有奖销售的，由监督检查部门责令停止违法行为，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05ac334135c1b := inBand 5000000 50000000
theorem rule_ff8081819ff541ea01a05ac334135c1b (fen : Nat) :
    fine_ff8081819ff541ea01a05ac334135c1b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05ac334135c1b 4999999, fine_ff8081819ff541ea01a05ac334135c1b 5000000, fine_ff8081819ff541ea01a05ac334135c1b 50000000, fine_ff8081819ff541ea01a05ac334135c1b 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文
第十三条　被供电企业确认窃电的用户，对供电企业中止供电有异议的，可以自被中止供电之日起十五日内，向供电企业所在地的电力行政管理部门投诉，由电力行政管理部门依法处理；也可以向当地消费者协会投诉或者直接向人民法院提起诉讼。
期限余量 · 「自被中止供电之日起十五日内」
-/
def left_ff8081818d0c98f0018d116ce9be1644 := remaining .day 15
theorem rule_ff8081818d0c98f0018d116ce9be1644 (used : Nat) :
    (∃ r : Int, left_ff8081818d0c98f0018d116ce9be1644 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d0c98f0018d116ce9be1644 .day 14, left_ff8081818d0c98f0018d116ce9be1644 .day 15, left_ff8081818d0c98f0018d116ce9be1644 .day 16, left_ff8081818d0c98f0018d116ce9be1644 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文
第十九条　古树名木大树实行养护责任制。县级以上人民政府古树名木大树主管部门应当按照下列规定确定古树名木大树的养护责任主体：
（一）文物保护单位、宗教活动场所以及其他机关、团体、企业事业单位用地范围内的古树名木大树，由用地单位负责养护；
（二）机场、铁路、公路、江河堤坝和水库湖渠用地范围内的古树名木大树，由其经营管理机构负责养护；
（三）城市道路、街巷、绿地、广场以及其他公共设施用地范围内的古树名木大树，由城市园林绿化管理机构负责养护；
（四）风景名胜区、森林公园、地质公园、湿地公园、城市公园范围内的古树名木大树，由其管理机构负责养护；
（五）农村集体所有的古树名木大树，由村民委员会或者村民小组负责养护；乡村道路两旁和其他非农村集体所有的古树名木大树，由乡镇人民政府负责养护；
（六）乡镇街道、广场以及其他公共设施用地范围内的古树名木大树，由乡镇人民政府、街道办事处（社区服务管理机构）负责养护；
（七）城镇住宅小区内、村民居民房前屋后及院落内的古树名木大树，权属不明的，由乡镇人民政府、街道办事处（社区服务管理机构）负责养护；
（八）个人所有的古树名木大树，由个人负责养护。
单位和个人对确定的古树名木大树养护责任主体有异议的，可以向县级以上人民政府古树名木大树主管部门申请复核。县级以上人民政府古树名木大树主管部门应当自收到申请之日起10日内作出决定。
期限余量 · 「自收到申请之日起10日内」
-/
def left_ff80808171e9e18101721760080f46d6 := remaining .day 10
theorem rule_ff80808171e9e18101721760080f46d6 (used : Nat) :
    (∃ r : Int, left_ff80808171e9e18101721760080f46d6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808171e9e18101721760080f46d6 .day 9, left_ff80808171e9e18101721760080f46d6 .day 10, left_ff80808171e9e18101721760080f46d6 .day 11, left_ff80808171e9e18101721760080f46d6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文
第二十六条　司法鉴定机构自收到委托和鉴定材料之日起七个工作日内确定是否接受委托。对于复杂、疑难或者特殊鉴定事项的委托，司法鉴定机构可以与委托人协商接受委托的时间。
司法鉴定机构决定接受委托的，应当与委托人签订司法鉴定委托书；不接受委托的，应当向委托人书面说明理由，退还鉴定材料。
期限余量 · 「自收到委托和鉴定材料之日起七个工作日内」
-/
def left_ff8081818e750883018ecab1297227d9 := remaining .workday 7
theorem rule_ff8081818e750883018ecab1297227d9 (used : Nat) :
    (∃ r : Int, left_ff8081818e750883018ecab1297227d9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818e750883018ecab1297227d9 .workday 6, left_ff8081818e750883018ecab1297227d9 .workday 7, left_ff8081818e750883018ecab1297227d9 .workday 8, left_ff8081818e750883018ecab1297227d9 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文
第十四条　地方各级人民代表大会代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照《选举法》的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在30日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
期限余量 · 「30日内」
-/
def left_ff8081817bf35707017c1087dc34243a := remaining .day 30
theorem rule_ff8081817bf35707017c1087dc34243a (used : Nat) :
    (∃ r : Int, left_ff8081817bf35707017c1087dc34243a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817bf35707017c1087dc34243a .day 29, left_ff8081817bf35707017c1087dc34243a .day 30, left_ff8081817bf35707017c1087dc34243a .day 31, left_ff8081817bf35707017c1087dc34243a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文
第五十三条　县级以上人民代表大会常务委员会应当每年4月底前听取并审议上一年度备案审查工作情况的报告，并将备案审查工作情况的报告在公报和门户网站上向社会公开。
备案审查工作机构应当自备案审查工作情况报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会。
期限余量 · 「自备案审查工作情况报告审议结束之日起三十日内」
-/
def left_ff808181927f12760192ae3ab4dc0a93 := remaining .day 30
theorem rule_ff808181927f12760192ae3ab4dc0a93 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192ae3ab4dc0a93 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760192ae3ab4dc0a93 .day 29, left_ff808181927f12760192ae3ab4dc0a93 .day 30, left_ff808181927f12760192ae3ab4dc0a93 .day 31, left_ff808181927f12760192ae3ab4dc0a93 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文
第二十三条　合同当事人违反本条例第十四条第一款规定，拒不履行法定义务和接受监督检查的，由市场监管部门或者其他有关行政主管部门予以警告，并可处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818d0c98f0018d116d613e1651 := inBand 50000 200000
theorem rule_ff8081818d0c98f0018d116d613e1651 (fen : Nat) :
    fine_ff8081818d0c98f0018d116d613e1651 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818d0c98f0018d116d613e1651 49999, fine_ff8081818d0c98f0018d116d613e1651 50000, fine_ff8081818d0c98f0018d116d613e1651 200000, fine_ff8081818d0c98f0018d116d613e1651 200001) =
    (false, true, true, false) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文
第四十五条　违反本条例第十八条第二款规定的，由城市管理行政执法部门责令改正，情节严重的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05ad5d05b5d61 := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a05ad5d05b5d61 (fen : Nat) :
    fine_ff8081819ff541ea01a05ad5d05b5d61 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05ad5d05b5d61 99999, fine_ff8081819ff541ea01a05ad5d05b5d61 100000, fine_ff8081819ff541ea01a05ad5d05b5d61 1000000, fine_ff8081819ff541ea01a05ad5d05b5d61 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文
第五十八条　违反本条例第三十三条第三款规定，未按照规定集中收集、定点堆放、清运或者利用处置家庭装饰装修建筑垃圾的，由县级以上人民政府城市管理综合执法部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a05ad3bfea4f38 := inBand 10000 100000
theorem rule_ff8081819ff54ab801a05ad3bfea4f38 (fen : Nat) :
    fine_ff8081819ff54ab801a05ad3bfea4f38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a05ad3bfea4f38 9999, fine_ff8081819ff54ab801a05ad3bfea4f38 10000, fine_ff8081819ff54ab801a05ad3bfea4f38 100000, fine_ff8081819ff54ab801a05ad3bfea4f38 100001) =
    (false, true, true, false) := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文
第三十三条　违反本条例第十二条第二款规定的，由县级以上人民政府林业主管部门责令限期改正，恢复原状，逾期不改的，处以500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_2c90e5b9692e825301699e463e6e6964 := inBand 50000 500000
theorem rule_2c90e5b9692e825301699e463e6e6964 (fen : Nat) :
    fine_2c90e5b9692e825301699e463e6e6964 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5b9692e825301699e463e6e6964 49999, fine_2c90e5b9692e825301699e463e6e6964 50000, fine_2c90e5b9692e825301699e463e6e6964 500000, fine_2c90e5b9692e825301699e463e6e6964 500001) =
    (false, true, true, false) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文
第六十条　违反本条例规定，破坏或者擅自改变永久基本农田保护标志的，由乡镇人民政府、街道办事处责令恢复原状，可以处三百元以上一千元以下的罚款。
罚款区间 · 「三百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a05ad9e761503e := inBand 30000 100000
theorem rule_ff8081819ff54ab801a05ad9e761503e (fen : Nat) :
    fine_ff8081819ff54ab801a05ad9e761503e fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a05ad9e761503e 29999, fine_ff8081819ff54ab801a05ad9e761503e 30000, fine_ff8081819ff54ab801a05ad9e761503e 100000, fine_ff8081819ff54ab801a05ad9e761503e 100001) =
    (false, true, true, false) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文
第六十六条　省人民政府和市、州人民政府制定的规章，应当于公布后三十日内报省人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff8081818d736ac1018d780aad2b14c2 := remaining .day 30
theorem rule_ff8081818d736ac1018d780aad2b14c2 (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018d780aad2b14c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736ac1018d780aad2b14c2 .day 29, left_ff8081818d736ac1018d780aad2b14c2 .day 30, left_ff8081818d736ac1018d780aad2b14c2 .day 31, left_ff8081818d736ac1018d780aad2b14c2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文
第三十条　科研机构、高等院校因科研、教学和科普需要采掘古生物化石的，应当向采掘地县级人民政府国土资源行政主管部门提交古生物化石采掘方案，经省人民政府国土资源行政主管部门组织专家对方案进行评审后作出决定。省人民政府国土资源行政主管部门应当自采掘地县级人民政府国土资源行政主管部门收到方案之日起20日内作出决定。
古生物化石采掘方案应当包括采掘者的基本情况、采掘目的、时间、地点、范围、种类、数量、采掘方式、保存方式、环境恢复措施等。
采掘者必须按照专家评审通过的方案进行采掘。采掘地的县级人民政府国土资源行政主管部门应当对采掘活动进行监督。
采掘者在采掘活动结束后30日内，应当将采掘获得的古生物化石完整档案，如实报当地县级人民政府国土资源行政主管部门备案。经确认属重要古生物化石的，应当交由省人民政府国土资源行政主管部门指定的机构保存。
期限余量 · 「自采掘地县级人民政府国土资源行政主管部门收到方案之日起20日内」
-/
def left_ff8080816eb1afb8016ebb8c05af184f := remaining .day 20
theorem rule_ff8080816eb1afb8016ebb8c05af184f (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb8c05af184f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eb1afb8016ebb8c05af184f .day 19, left_ff8080816eb1afb8016ebb8c05af184f .day 20, left_ff8080816eb1afb8016ebb8c05af184f .day 21, left_ff8080816eb1afb8016ebb8c05af184f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文
第三十八条　建设工程竣工后，建设单位或者个人应当向建设工程所在地市、县城乡规划主管部门提出竣工规划核实申请。
建设工程符合规划许可要求的，城乡规划主管部门应当自收到申请之日起十日内出具建设工程竣工规划核实文件。
建设工程未取得城乡规划主管部门出具的建设工程竣工规划核实文件的，建设单位不得组织竣工验收，建设行政主管部门不予办理建设工程竣工验收备案手续，房地产行政主管部门不予办理房屋权属登记。
建设工程竣工验收后六个月内，建设单位应当向城乡规划主管部门报送有关竣工验收资料。
期限余量 · 「自收到申请之日起十日内」
-/
def left_ff8081818d0c93b6018d116dd49c1ce7 := remaining .day 10
theorem rule_ff8081818d0c93b6018d116dd49c1ce7 (used : Nat) :
    (∃ r : Int, left_ff8081818d0c93b6018d116dd49c1ce7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818d0c93b6018d116dd49c1ce7 .day 9, left_ff8081818d0c93b6018d116dd49c1ce7 .day 10, left_ff8081818d0c93b6018d116dd49c1ce7 .day 11, left_ff8081818d0c93b6018d116dd49c1ce7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文
第二十九条　城市公共交通经营者应当按照国家和省的有关规定维护、检测车辆，并建立车辆技术档案。
城市公共交通经营者更新车辆的，应当到各市州、县（市、区）客运管理机构办理变更手续，客运管理机构应当自收到更新车辆申请之日起10日内办结道路运输相关手续。更新车辆的技术标准等应当符合许可地人民政府的有关规定。
车辆更新后，原许可的经营权期限不变。更新手续未办结的车辆不得投入运营。
期限余量 · 「自收到更新车辆申请之日起10日内」
-/
def left_ff8081819b697249019b86ef9b6f58d1 := remaining .day 10
theorem rule_ff8081819b697249019b86ef9b6f58d1 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b86ef9b6f58d1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819b697249019b86ef9b6f58d1 .day 9, left_ff8081819b697249019b86ef9b6f58d1 .day 10, left_ff8081819b697249019b86ef9b6f58d1 .day 11, left_ff8081819b697249019b86ef9b6f58d1 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文
第三十五条　居民委员会成员可以向居民委员会提出辞职申请，居民委员会应当自收到辞职申请之日起三十日内召开居民会议或者居民代表会议进行审议决定。决定接受其辞职的，其职务自居民会议或者居民代表会议审议通过之日起终止。
期限余量 · 「自收到辞职申请之日起三十日内」
-/
def left_ff8081819e48b493019ef231704b7134 := remaining .day 30
theorem rule_ff8081819e48b493019ef231704b7134 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019ef231704b7134 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819e48b493019ef231704b7134 .day 29, left_ff8081819e48b493019ef231704b7134 .day 30, left_ff8081819e48b493019ef231704b7134 .day 31, left_ff8081819e48b493019ef231704b7134 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文
第四十五条　城市市容和环境卫生行政部门或者城市综合行政执法部门应当建立城市市容和环境卫生举报、投诉受理制度。
城市市容和环境卫生行政部门或者城市综合行政执法部门应当自受理投诉之日起十日内将处理结果答复投诉人。
期限余量 · 「自受理投诉之日起十日内」
-/
def left_ff8081819ff541ea01a05ade24615ebd := remaining .day 10
theorem rule_ff8081819ff541ea01a05ade24615ebd (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a05ade24615ebd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff541ea01a05ade24615ebd .day 9, left_ff8081819ff541ea01a05ade24615ebd .day 10, left_ff8081819ff541ea01a05ade24615ebd .day 11, left_ff8081819ff541ea01a05ade24615ebd .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文
第十条　新设立的房地产开发企业应当自领取营业执照之日起30日内，按照国家有关规定申请核发《暂定资质证书》。
期限余量 · 「自领取营业执照之日起30日内」
-/
def left_ff808181927f0931019300f1ccf968de := remaining .day 30
theorem rule_ff808181927f0931019300f1ccf968de (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019300f1ccf968de .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0931019300f1ccf968de .day 29, left_ff808181927f0931019300f1ccf968de .day 30, left_ff808181927f0931019300f1ccf968de .day 31, left_ff808181927f0931019300f1ccf968de .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文
第二十四条　燃气经营者应当向社会公布客户服务和投诉电话。燃气用户有权就燃气收费、服务等事项向燃气经营者申请查询，燃气经营者应当自收到查询申请之日起五日内予以答复。
燃气用户需要更名、注销或者暂停用气的，燃气经营者应当及时受理，并提供便利服务。燃气预缴费有剩余的，燃气经营者核实后应当及时退还燃气用户。
燃气管理部门应当向社会公布举报投诉电话，受理有关燃气安全、质量、收费标准以及服务质量等方面的举报和投诉，并依法及时处理。
期限余量 · 「自收到查询申请之日起五日内」
-/
def left_ff808181989c86500198a7d3ae8905cf := remaining .day 5
theorem rule_ff808181989c86500198a7d3ae8905cf (used : Nat) :
    (∃ r : Int, left_ff808181989c86500198a7d3ae8905cf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181989c86500198a7d3ae8905cf .day 4, left_ff808181989c86500198a7d3ae8905cf .day 5, left_ff808181989c86500198a7d3ae8905cf .day 6, left_ff808181989c86500198a7d3ae8905cf .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文
第二十三条　违反本条例有关规定的，按照下列规定处罚：
（一）违反本条例第九条第一项、第十条第一项、第十一条第一项规定的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）违反本条例第九条第二项规定的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处十万元以上一百万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（三）违反本条例第九条第三项规定的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下的罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（四）违反本条例第九条第四项规定的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下的罚款，农药使用者为个人的，处一万元以下的罚款；使用国家明令禁止使用的农药的，县级人民政府农业农村主管部门还应当没收国家明令禁止使用的农药；使用国家明令禁止使用的农药，被责令改正，拒不改正的，由农业农村主管部门依照有关法律、法规的规定予以处罚，并将案件移送公安机关依法处理；
（五）违反本条例第九条第五项规定的，由县级以上人民政府渔业行政主管部门没收装置、器具、有毒物质、渔获物和违法所得，并处二十万元以下的罚款；情节严重的，并处二十万元以上二百万元以下的罚款，吊销捕捞许可证，可以没收船舶；
（六）违反本条例第十条第二项规定的，由县级以上人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治；
（七）违反本条例第十条第三项、第四项以及第十一条第二项、第四项规定的，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下的罚款；可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（八）违反本条例第十条第五项以及第十一条第五项规定的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款；
（九）违反本条例第十四条规定的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，对单位处二万元以上二十万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff54a6401a05aeda6ff15b5 := inBand 100000 1000000
theorem rule_ff8081819ff54a6401a05aeda6ff15b5 (fen : Nat) :
    fine_ff8081819ff54a6401a05aeda6ff15b5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a05aeda6ff15b5 99999, fine_ff8081819ff54a6401a05aeda6ff15b5 100000, fine_ff8081819ff54a6401a05aeda6ff15b5 1000000, fine_ff8081819ff54a6401a05aeda6ff15b5 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文
第五十六条　违反本条例第二十五条第二款规定未备案或者擅自转租的，由通信管理部门责令改正，给予警告；拒不改正的，可处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016d13ff31d657d6 := inBand 500000 5000000
theorem rule_2c90e5ba6a291d8f016d13ff31d657d6 (fen : Nat) :
    fine_2c90e5ba6a291d8f016d13ff31d657d6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016d13ff31d657d6 499999, fine_2c90e5ba6a291d8f016d13ff31d657d6 500000, fine_2c90e5ba6a291d8f016d13ff31d657d6 5000000, fine_2c90e5ba6a291d8f016d13ff31d657d6 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文
第六十八条　违反本条例第三十八条第三款规定的，由县级以上人民政府生态环境主管部门责令限期拆除，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05ad4eae34f53 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a05ad4eae34f53 (fen : Nat) :
    fine_ff8081819ff54ab801a05ad4eae34f53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05ad4eae34f53 1999999, fine_ff8081819ff54ab801a05ad4eae34f53 2000000, fine_ff8081819ff54ab801a05ad4eae34f53 20000000, fine_ff8081819ff54ab801a05ad4eae34f53 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文
第二十七条　学生人身伤害事故纠纷调解委员会调解纠纷，应当自受理之日起30日内完成调解。当事人双方同意延期的，可以再延长30日。调解不成或者当事人已经提起诉讼的，应当终止调解。调解协议书签订后，双方当事人对调解协议书的履行或者调解协议的内容产生争议的，可以向人民法院提起诉讼。
期限余量 · 「自受理之日起30日内」
-/
def left_ff808181927f1276019300c8a36846f8 := remaining .day 30
theorem rule_ff808181927f1276019300c8a36846f8 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019300c8a36846f8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f1276019300c8a36846f8 .day 29, left_ff808181927f1276019300c8a36846f8 .day 30, left_ff808181927f1276019300c8a36846f8 .day 31, left_ff808181927f1276019300c8a36846f8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文
第二十四条　违反本条例第十五条规定，依法予以处罚，尚不构成犯罪的，由县级以上公安机关处以1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff808181927f1276019300c784a246f5 := inBand 100000 1000000
theorem rule_ff808181927f1276019300c784a246f5 (fen : Nat) :
    fine_ff808181927f1276019300c784a246f5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f1276019300c784a246f5 99999, fine_ff808181927f1276019300c784a246f5 100000, fine_ff808181927f1276019300c784a246f5 1000000, fine_ff808181927f1276019300c784a246f5 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文
第七十条　违反本条例第三十五条第二款规定的，协议无效；对生产经营单位的主要负责人、个人经营的投资人处2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081818364da140183b6b87f3a5b60 := inBand 2000000 10000000
theorem rule_ff8081818364da140183b6b87f3a5b60 (fen : Nat) :
    fine_ff8081818364da140183b6b87f3a5b60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818364da140183b6b87f3a5b60 1999999, fine_ff8081818364da140183b6b87f3a5b60 2000000, fine_ff8081818364da140183b6b87f3a5b60 10000000, fine_ff8081818364da140183b6b87f3a5b60 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文
第四十一条　违反本条例第十三条第一款、第二款和第十四条规定的，由安顺屯堡所在地县级以上人民政府有关行政管理部门责令改正，处1万元以上3万元以下罚款；情节严重的，处3万元以上10万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_4028abcc612777930161280c18c54cb9 := inBand 1000000 3000000
theorem rule_4028abcc612777930161280c18c54cb9 (fen : Nat) :
    fine_4028abcc612777930161280c18c54cb9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161280c18c54cb9 999999, fine_4028abcc612777930161280c18c54cb9 1000000, fine_4028abcc612777930161280c18c54cb9 3000000, fine_4028abcc612777930161280c18c54cb9 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文
第三十条　宗教教职人员的教职身份，由宗教团体按照本宗教的全国性宗教团体制定的宗教教职人员认定办法进行认定，并自认定之日起20日内，报县级以上人民政府宗教事务部门备案。
宗教团体在宗教教职人员备案后，向该宗教教职人员颁发宗教教职人员证书。
期限余量 · 「自认定之日起20日内」
-/
def left_2c90e5ba6a291d8f016d1406ca4157fb := remaining .day 20
theorem rule_2c90e5ba6a291d8f016d1406ca4157fb (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016d1406ca4157fb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5ba6a291d8f016d1406ca4157fb .day 19, left_2c90e5ba6a291d8f016d1406ca4157fb .day 20, left_2c90e5ba6a291d8f016d1406ca4157fb .day 21, left_2c90e5ba6a291d8f016d1406ca4157fb .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文
第二十六条　铁路、公路、水上、航空的货运和邮政、快递等物流运营单位有下列情形之一的，依法由铁路运输监管、交通运输、民航监管、邮政管理等主管部门处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处十万元以下罚款：
（一）未实行安全查验制度，对客户身份进行查验，或者未依照规定对运输、寄递物品进行安全检查或者开封验视的；
（二）对禁止运输、寄递，存在重大安全隐患，或者客户拒绝安全查验的物品予以运输、寄递的；
（三）未实行运输、寄递客户身份、物品信息登记制度的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081819aedd63e019b11bc98210177 := inBand 10000000 50000000
theorem rule_ff8081819aedd63e019b11bc98210177 (fen : Nat) :
    fine_ff8081819aedd63e019b11bc98210177 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819aedd63e019b11bc98210177 9999999, fine_ff8081819aedd63e019b11bc98210177 10000000, fine_ff8081819aedd63e019b11bc98210177 50000000, fine_ff8081819aedd63e019b11bc98210177 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文
第二十三条　居民委员会主任实行任期和离任经济责任审计，审计包括下列事项：
（一）居民委员会财务收支情况；
（二）政府拨付和接受社会捐赠的资金、物资管理使用情况；
（三）筹集资金使用情况；
（四）本社区三分之一以上居民代表或者十分之一以上的居民要求审计的其他事项。
居民委员会主任的任期和离任经济责任审计，由不设区的市、市辖区的人民政府财政部门、审计部门指导，街道办事处负责组织，审计结果应当公布，其中届中离任经济责任审计结果应当自离任之日起六十日内公布；届满离任经济责任审计结果应当在下一届居民委员会选举之前公布。
期限余量 · 「自离任之日起六十日内」
-/
def left_ff8081819e48b44c019ef23b5ca914b6 := remaining .day 60
theorem rule_ff8081819e48b44c019ef23b5ca914b6 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019ef23b5ca914b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819e48b44c019ef23b5ca914b6 .day 59, left_ff8081819e48b44c019ef23b5ca914b6 .day 60, left_ff8081819e48b44c019ef23b5ca914b6 .day 61, left_ff8081819e48b44c019ef23b5ca914b6 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文
第二十六条　村民委员会成员实行任期和离任经济责任审计，审计包括下列事项：
（一）本村财务收支情况；
（二）本村债权债务情况；
（三）政府拨付和接受社会捐赠的资金、物资管理使用情况；
（四）本村公益事业建设项目招标投标情况；
（五）本村资金管理使用情况；
（六）本村五分之一以上的村民要求审计的其他事项。
村民委员会成员的任期和离任经济责任审计，由县级人民政府农业农村部门、财政部门或者乡、民族乡、镇的人民政府负责组织，审计结果应当公布，其中届中离任经济责任审计结果应当自离任之日起六十日内公布；届满离任经济责任审计结果应当在下一届村民委员会选举之前公布。
期限余量 · 「自离任之日起六十日内」
-/
def left_ff8081819e48b493019ef2562a217390 := remaining .day 60
theorem rule_ff8081819e48b493019ef2562a217390 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b493019ef2562a217390 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819e48b493019ef2562a217390 .day 59, left_ff8081819e48b493019ef2562a217390 .day 60, left_ff8081819e48b493019ef2562a217390 .day 61, left_ff8081819e48b493019ef2562a217390 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文
第五条　上级国家机关所作的决议、决定、命令和指示，应当充分考虑民族自治地方的实际，如有不适合民族自治地方实际情况的，民族自治地方的自治机关可以报经该上级国家机关批准，变通执行或者停止执行；该上级国家机关应当在收到报告之日起60日内给予答复。
期限余量 · 「60日内」
-/
def left_4028abcc61277793016127c7be830895 := remaining .day 60
theorem rule_4028abcc61277793016127c7be830895 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c7be830895 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127c7be830895 .day 59, left_4028abcc61277793016127c7be830895 .day 60, left_4028abcc61277793016127c7be830895 .day 61, left_4028abcc61277793016127c7be830895 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文
第十条　建设水工程，在建设项目报请批准或者核准前，县级以上人民政府水行政主管部门应当按照管理权限对水工程的建设是否符合水资源规划进行审查。
有管理权的县级以上人民政府水行政主管部门，应当自收到申请材料之日起十五日内，按照国家有关规定进行审查，对符合水资源规划的，作出同意的书面意见；对不符合水资源规划的，作出不同意的书面意见并说明理由。
未经审查或者经审查不符合水资源规划的建设水工程，有关部门不得批准或者核准。
期限余量 · 「自收到申请材料之日起十五日内」
-/
def left_ff8081819ff54a6401a05ae0dd2614d6 := remaining .day 15
theorem rule_ff8081819ff54a6401a05ae0dd2614d6 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a05ae0dd2614d6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54a6401a05ae0dd2614d6 .day 14, left_ff8081819ff54a6401a05ae0dd2614d6 .day 15, left_ff8081819ff54a6401a05ae0dd2614d6 .day 16, left_ff8081819ff54a6401a05ae0dd2614d6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文
第二十五条　当事人对公安机关处罚决定不服的，可以自接到处罚通知之日起5日内，向上一级公安机关提出申诉，上一级公安机关应当自接到申诉之日起5日内作出裁决；对上一级公安机关裁决不服的，可以自接到裁决通知之日起5日内，向人民法院提起诉讼。
期限余量 · 「自接到处罚通知之日起5日内」
-/
def left_4028abcc61277793016128888c933fb3 := remaining .day 5
theorem rule_4028abcc61277793016128888c933fb3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128888c933fb3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016128888c933fb3 .day 4, left_4028abcc61277793016128888c933fb3 .day 5, left_4028abcc61277793016128888c933fb3 .day 6, left_4028abcc61277793016128888c933fb3 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文
第三十一条　违反本条例规定，单位或者个人在职业介绍、职业培训、职业技能鉴定等活动中弄虚作假，谋取不正当利益的，由人力资源和社会保障部门责令改正，可处以1万元以上5万元以下的罚款，有违法所得的，没收违法所得。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_4028abcc61277793016127cc68530cb8 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127cc68530cb8 (fen : Nat) :
    fine_4028abcc61277793016127cc68530cb8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127cc68530cb8 999999, fine_4028abcc61277793016127cc68530cb8 1000000, fine_4028abcc61277793016127cc68530cb8 5000000, fine_4028abcc61277793016127cc68530cb8 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文
第二十条　工会应当监督、检查职工代表大会或者职工大会决议的执行，发现问题应当向企业、事业单位、社会组织提出意见和建议，并报告上级工会。
企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度，工会有权要求纠正，企业、事业单位、社会组织应当在十五日内给予书面答复。
期限余量 · 「十五日内」
-/
def left_ff8081819aedd63e019b11a90e10005c := remaining .day 15
theorem rule_ff8081819aedd63e019b11a90e10005c (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b11a90e10005c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819aedd63e019b11a90e10005c .day 14, left_ff8081819aedd63e019b11a90e10005c .day 15, left_ff8081819aedd63e019b11a90e10005c .day 16, left_ff8081819aedd63e019b11a90e10005c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文
第十二条　社会保险行政部门应当自受理工伤认定申请之日起60日内作出是否认定工伤的决定，并将认定工伤决定书或者不予认定工伤决定书送达申请工伤认定的职工或者其近亲属和该职工所在单位。
社会保险行政部门对于事实清楚、权利义务明确的工伤认定申请，应当自受理工伤认定申请之日起15日内作出工伤认定决定。
期限余量 · 「自受理工伤认定申请之日起15日内」
-/
def left_4028abcc61277793016127d6862b157e := remaining .day 15
theorem rule_4028abcc61277793016127d6862b157e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d6862b157e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127d6862b157e .day 14, left_4028abcc61277793016127d6862b157e .day 15, left_4028abcc61277793016127d6862b157e .day 16, left_4028abcc61277793016127d6862b157e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文
第三十六条　特许经营者有本条例第二十六条第一项行为的，处以1万元以上3万元以下罚款；情节严重的，撤销特许经营权。
特许经营者有本条例第二十六条第二项、第三项、第四项或者第五项行为的，依法没收其非法所得，责令限期改正；拒不改正的，并处以3万元以上5万元以下罚款；情节严重的，撤销特许经营权。
特许经营者有本条例第二十六条第六项、第七项、第八项行为的，处以5万元以上10万元以下罚款，并责令立即改正；拒不改正的，撤销特许经营权。造成他人损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_4028abcc61277793016127c7da1208b5 := inBand 1000000 3000000
theorem rule_4028abcc61277793016127c7da1208b5 (fen : Nat) :
    fine_4028abcc61277793016127c7da1208b5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127c7da1208b5 999999, fine_4028abcc61277793016127c7da1208b5 1000000, fine_4028abcc61277793016127c7da1208b5 3000000, fine_4028abcc61277793016127c7da1208b5 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文
第三十条　违反第十二条规定的，由县级以上人民政府广播电视行政管理部门责令撤除非法设立的广播电台、电视台，没收设备和经营所得，处以1万元以上2万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def fine_ff8081818364da140183c64181a76716 := inBand 1000000 2000000
theorem rule_ff8081818364da140183c64181a76716 (fen : Nat) :
    fine_ff8081818364da140183c64181a76716 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8081818364da140183c64181a76716 999999, fine_ff8081818364da140183c64181a76716 1000000, fine_ff8081818364da140183c64181a76716 2000000, fine_ff8081818364da140183c64181a76716 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文
第四十六条　工程竣工后，建设单位应当组织工程勘察、设计、施工、监理等有关单位进行竣工验收，经验收合格后，方可交付使用。
建设单位应当自建设工程竣工验收合格之日起30日内，向住房城乡建设主管部门或者其他有关部门备案。验收不合格的建设工程不得交付使用，施工单位应当负责返修。返修费用和由此造成的经济损失由责任方承担。
民用建设工程竣工验收前应当进行室内环境质量检测。
住宅工程应当实施质量分户验收。
期限余量 · 「自建设工程竣工验收合格之日起30日内」
-/
def left_ff808181844232f701848a7452ef1a74 := remaining .day 30
theorem rule_ff808181844232f701848a7452ef1a74 (used : Nat) :
    (∃ r : Int, left_ff808181844232f701848a7452ef1a74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844232f701848a7452ef1a74 .day 29, left_ff808181844232f701848a7452ef1a74 .day 30, left_ff808181844232f701848a7452ef1a74 .day 31, left_ff808181844232f701848a7452ef1a74 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文
第二十五条　有服兵役义务的公民拒绝、逃避兵役登记的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府强制其履行兵役义务，并处以一千元以上一万元以下罚款。
应征公民拒绝、逃避征集服现役的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府强制其履行兵役义务，并处以一万元以上三万元以下罚款；拒不改正的，依法不得录用为公务员或者参照《中华人民共和国公务员法》管理的工作人员，不得招录、聘用为国有企业和事业单位工作人员，两年内不准出境或者升学复学，纳入履行国防义务严重失信主体名单实施联合惩戒。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f09310192ae47ff497884 := inBand 1000000 3000000
theorem rule_ff808181927f09310192ae47ff497884 (fen : Nat) :
    fine_ff808181927f09310192ae47ff497884 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f09310192ae47ff497884 999999, fine_ff808181927f09310192ae47ff497884 1000000, fine_ff808181927f09310192ae47ff497884 3000000, fine_ff808181927f09310192ae47ff497884 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文
第四十条　依法必须进行招标的项目，招标人应当自发出中标通知书之日起15日内，向有关行政监督部门提交招标投标情况的书面报告。
期限余量 · 「自发出中标通知书之日起15日内」
-/
def left_ff808181927f127601931e4f39c116dd := remaining .day 15
theorem rule_ff808181927f127601931e4f39c116dd (used : Nat) :
    (∃ r : Int, left_ff808181927f127601931e4f39c116dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f127601931e4f39c116dd .day 14, left_ff808181927f127601931e4f39c116dd .day 15, left_ff808181927f127601931e4f39c116dd .day 16, left_ff808181927f127601931e4f39c116dd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文
第十七条　政府数据使用部门申请共享的数据未列入提供部门共享目录的，提供部门应当自收到申请之日起10个工作日内答复；同意共享的，应当列入目录进行采集，并按照规定实施共享；不同意共享的，应当说明理由。
期限余量 · 「自收到申请之日起10个工作日内」
-/
def left_ff80808177e75f88017842d9f0535ad7 := remaining .workday 10
theorem rule_ff80808177e75f88017842d9f0535ad7 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017842d9f0535ad7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808177e75f88017842d9f0535ad7 .workday 9, left_ff80808177e75f88017842d9f0535ad7 .workday 10, left_ff80808177e75f88017842d9f0535ad7 .workday 11, left_ff80808177e75f88017842d9f0535ad7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文
第二十七条　违反本条例第二十一条的规定，伪造、涂改文物审核标识的，由省人民政府文物行政主管部门责令改正，可处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_ff808181927f0931019300d0d8f56851 := inBand 500000 5000000
theorem rule_ff808181927f0931019300d0d8f56851 (fen : Nat) :
    fine_ff808181927f0931019300d0d8f56851 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f0931019300d0d8f56851 499999, fine_ff808181927f0931019300d0d8f56851 500000, fine_ff808181927f0931019300d0d8f56851 5000000, fine_ff808181927f0931019300d0d8f56851 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文
第二十四条　违反本条例第十七条规定，由省住房和城乡建设行政主管部门收缴认定证书，处以5000元以上3万元以下罚款，3年内不受理该企业产品认定申请。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def fine_ff8080816eea6bee016efe488fdd470d := inBand 500000 3000000
theorem rule_ff8080816eea6bee016efe488fdd470d (fen : Nat) :
    fine_ff8080816eea6bee016efe488fdd470d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8080816eea6bee016efe488fdd470d 499999, fine_ff8080816eea6bee016efe488fdd470d 500000, fine_ff8080816eea6bee016efe488fdd470d 3000000, fine_ff8080816eea6bee016efe488fdd470d 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文
第六十九条　旅游主管部门及有关主管部门应当加强对旅游行业协会的监督管理，支持旅游行业协会开展行业服务和行业自律。
旅游主管部门及有关部门对旅游行业协会提出的意见和建议，应当自收到书面意见和建议之日起三十日内，将处理情况书面回复旅游行业协会。
期限余量 · 「自收到书面意见和建议之日起三十日内」
-/
def left_ff808181971b83ab01977791ebec5241 := remaining .day 30
theorem rule_ff808181971b83ab01977791ebec5241 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01977791ebec5241 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b83ab01977791ebec5241 .day 29, left_ff808181971b83ab01977791ebec5241 .day 30, left_ff808181971b83ab01977791ebec5241 .day 31, left_ff808181971b83ab01977791ebec5241 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文
第四十一条　违反本条例第十三条规定的，由注册地派出机构责令改正，拒不改正的，处以1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_2c90e5b96a292396016a538a4e0604e6 := inBand 1000000 3000000
theorem rule_2c90e5b96a292396016a538a4e0604e6 (fen : Nat) :
    fine_2c90e5b96a292396016a538a4e0604e6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b96a292396016a538a4e0604e6 999999, fine_2c90e5b96a292396016a538a4e0604e6 1000000, fine_2c90e5b96a292396016a538a4e0604e6 3000000, fine_2c90e5b96a292396016a538a4e0604e6 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文
第八十三条　违反本条例第三十五条规定的，由市场监督管理、应急管理、公安等部门按照职责分工责令限期改正，给予警告；拒不改正或者造成严重后果的，责令停业整顿或者吊销营业执照、吊销相关许可证，并处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181989c88400198a7cb1b200d5c := inBand 1000000 10000000
theorem rule_ff808181989c88400198a7cb1b200d5c (fen : Nat) :
    fine_ff808181989c88400198a7cb1b200d5c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181989c88400198a7cb1b200d5c 999999, fine_ff808181989c88400198a7cb1b200d5c 1000000, fine_ff808181989c88400198a7cb1b200d5c 10000000, fine_ff808181989c88400198a7cb1b200d5c 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文
第三十五条　村民委员会成员可以向村民委员会提出辞职申请，村民委员会应当自收到辞职申请之日起三十日内召开村民会议或者村民代表会议进行审议决定。决定接受其辞职的，其职务自村民会议或者村民代表会议审议通过之日起终止。
期限余量 · 「自收到辞职申请之日起三十日内」
-/
def left_ff8081819e48b3aa019ef24d8f9c18e7 := remaining .day 30
theorem rule_ff8081819e48b3aa019ef24d8f9c18e7 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b3aa019ef24d8f9c18e7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819e48b3aa019ef24d8f9c18e7 .day 29, left_ff8081819e48b3aa019ef24d8f9c18e7 .day 30, left_ff8081819e48b3aa019ef24d8f9c18e7 .day 31, left_ff8081819e48b3aa019ef24d8f9c18e7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文
第三十四条　违反本条例第十八条规定行为，在非指定地点倾倒、抛撒或者堆放建筑垃圾，造成环境污染的，由乡（镇）人民政府、街道办事处根据省的决定或县级人民政府有关部门委托，责令限期改正，对单位依法处以罚款，对个人处二百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081818fe2c502018ff0ad7c304470 := inBand 20000 50000
theorem rule_ff8081818fe2c502018ff0ad7c304470 (fen : Nat) :
    fine_ff8081818fe2c502018ff0ad7c304470 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081818fe2c502018ff0ad7c304470 19999, fine_ff8081818fe2c502018ff0ad7c304470 20000, fine_ff8081818fe2c502018ff0ad7c304470 50000, fine_ff8081818fe2c502018ff0ad7c304470 50001) =
    (false, true, true, false) := by decide

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文
第四十九条　违反本条例第四十三条规定，虚假上报林木种苗信息数据的，由县级以上人民政府林业主管部门责令限期改正；逾期未改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081818d0c93b6018d116c65721cab := inBand 200000 2000000
theorem rule_ff8081818d0c93b6018d116c65721cab (fen : Nat) :
    fine_ff8081818d0c93b6018d116c65721cab fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081818d0c93b6018d116c65721cab 199999, fine_ff8081818d0c93b6018d116c65721cab 200000, fine_ff8081818d0c93b6018d116c65721cab 2000000, fine_ff8081818d0c93b6018d116c65721cab 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文
第十三条　申请设立省级森林公园的，县级人民政府林业行政主管部门应当自收到申请报告及有关资料之日起15日内提出审核意见并报市、州人民政府林业行政主管部门审核。市、州人民政府林业行政主管部门应当自收到审核意见之日起15日内提出审核意见并报省人民政府林业行政主管部门审批。省人民政府林业行政主管部门应当自收到审核意见之日起20日内作出书面决定。对符合条件的，作出准予许可的决定；对不符合条件的，作出不予许可的决定并书面说明理由。
期限余量 · 「自收到审核意见之日起15日内」
-/
def left_ff8080816eb1afb8016ebf57dcd64c6d := remaining .day 15
theorem rule_ff8080816eb1afb8016ebf57dcd64c6d (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebf57dcd64c6d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ebf57dcd64c6d .day 14, left_ff8080816eb1afb8016ebf57dcd64c6d .day 15, left_ff8080816eb1afb8016ebf57dcd64c6d .day 16, left_ff8080816eb1afb8016ebf57dcd64c6d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文
第四十三条　违反本条例规定，破坏和侵占森林消防通道、标志、宣传碑（牌）、瞭望台（塔）、隔离带等设施设备的，依法赔偿损失，由县级以上人民政府林业主管部门责令停止违法行为，对个人处以500元以上5000元以下罚款，对单位处以1万元以上2万元以下罚款。
罚款区间 · 「1万元以上2万元以下罚款」
-/
def fine_ff808181927f1276019300d636934736 := inBand 1000000 2000000
theorem rule_ff808181927f1276019300d636934736 (fen : Nat) :
    fine_ff808181927f1276019300d636934736 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff808181927f1276019300d636934736 999999, fine_ff808181927f1276019300d636934736 1000000, fine_ff808181927f1276019300d636934736 2000000, fine_ff808181927f1276019300d636934736 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文
第二十二条　公民对医疗保健机构出具的婚前医学检查、遗传病诊断、产前诊断结果持有异议的，可以在接到诊断结果之日起十五日内向当地母婴保健医学技术鉴定委员会提出书面的鉴定申请。
母婴保健医学技术鉴定委员会应当在接到鉴定申请之日起三十日内作出医学技术鉴定结论；特殊情况最长不得超过九十日。对鉴定结论仍有异议的，可以在收到鉴定结论之日起十五日内向上一级母婴保健医学技术鉴定委员会申请重新鉴定。
省母婴保健医学技术鉴定委员会的鉴定结论为最终鉴定结论。
期限余量 · 「三十日内」
-/
def left_ff808181927f12760192b3229e75197d := remaining .day 30
theorem rule_ff808181927f12760192b3229e75197d (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192b3229e75197d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760192b3229e75197d .day 29, left_ff808181927f12760192b3229e75197d .day 30, left_ff808181927f12760192b3229e75197d .day 31, left_ff808181927f12760192b3229e75197d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文
第十七条　单位拒绝完成民兵、预备役工作任务或者阻挠公民履行民兵、预备役工作义务的，由县级人民政府责令限期改正，拒不改正的，可处以2000元以上１万元以下罚款；对直接负责的主管人员和其他直接责任人员，依法给予行政处分，并可处以200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_4028abcc61277793016127c56d670644 := inBand 20000 100000
theorem rule_4028abcc61277793016127c56d670644 (fen : Nat) :
    fine_4028abcc61277793016127c56d670644 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc61277793016127c56d670644 19999, fine_4028abcc61277793016127c56d670644 20000, fine_4028abcc61277793016127c56d670644 100000, fine_4028abcc61277793016127c56d670644 100001) =
    (false, true, true, false) := by decide

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文
第四十九条　违反本条例第十八条规定，能效测评机构出具虚假测评报告的，由县级以上人民政府住房和城乡建设行政主管部门责令限期改正，处以5万元以上10万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebbe9429f2edf := inBand 5000000 10000000
theorem rule_ff8080816eb1afb8016ebbe9429f2edf (fen : Nat) :
    fine_ff8080816eb1afb8016ebbe9429f2edf fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebbe9429f2edf 4999999, fine_ff8080816eb1afb8016ebbe9429f2edf 5000000, fine_ff8080816eb1afb8016ebbe9429f2edf 10000000, fine_ff8080816eb1afb8016ebbe9429f2edf 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文
第二十七条　民用航空管理机构、机场管理机构、机场运营主体、航空运输企业以及其他驻场单位应当配合相关部门处理消费者的申诉、投诉，建立服务投诉受理制度，公布投诉受理单位和投诉方式。对于旅客和货主的投诉，受理单位应当及时答复；不能及时答复的，应当自受理之日起十日内作出答复。
受理单位和责任单位应当在确定的时间内完成投诉所涉及问题的处理。
期限余量 · 「自受理之日起十日内」
-/
def left_ff8081818d0c9751018d116ba047119c := remaining .day 10
theorem rule_ff8081818d0c9751018d116ba047119c (used : Nat) :
    (∃ r : Int, left_ff8081818d0c9751018d116ba047119c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818d0c9751018d116ba047119c .day 9, left_ff8081818d0c9751018d116ba047119c .day 10, left_ff8081818d0c9751018d116ba047119c .day 11, left_ff8081818d0c9751018d116ba047119c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文
第二十三条　违反本条例第七条第二款规定，尚不构成犯罪的，由县以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可处以1000元以上1万元以下罚款。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebfcee6fb5bd7 := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016ebfcee6fb5bd7 (fen : Nat) :
    fine_ff8080816eb1afb8016ebfcee6fb5bd7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebfcee6fb5bd7 99999, fine_ff8080816eb1afb8016ebfcee6fb5bd7 100000, fine_ff8080816eb1afb8016ebfcee6fb5bd7 1000000, fine_ff8080816eb1afb8016ebfcee6fb5bd7 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文
第三十二条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构按照下列规定予以处罚：
（一）拒绝对防雷装置进行检测或者经检测不合格又不按照规定限期整改的，处以500元以上5000元以下罚款；
（二）不具备防雷装置检测资质，擅自从事防雷装置检测的，处以5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def fine_ff808181927f127601931e4c0ee416c2 := inBand 500000 3000000
theorem rule_ff808181927f127601931e4c0ee416c2 (fen : Nat) :
    fine_ff808181927f127601931e4c0ee416c2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181927f127601931e4c0ee416c2 499999, fine_ff808181927f127601931e4c0ee416c2 500000, fine_ff808181927f127601931e4c0ee416c2 3000000, fine_ff808181927f127601931e4c0ee416c2 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文
第二十九条　依法应当安装的防雷装置竣工后，建设单位应当依照规定向县级以上气象主管机构申请验收。气象主管机构应当自收到防雷装置竣工验收申请之日起5日内进行验收，并出具验收意见。对符合国家规定的防雷技术规范和标准的，应当予以批准；对不符合的，作出不予批准的书面决定并说明理由。
新建、改建、扩建的建（构）筑物竣工验收后，建设单位应当将气象主管机构出具的防雷装置验收合格文件一并送建设行政主管部门备案。
期限余量 · 「自收到防雷装置竣工验收申请之日起5日内」
-/
def left_ff8080816eb1afb8016ebb93818f1a4b := remaining .day 5
theorem rule_ff8080816eb1afb8016ebb93818f1a4b (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb93818f1a4b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8080816eb1afb8016ebb93818f1a4b .day 4, left_ff8080816eb1afb8016ebb93818f1a4b .day 5, left_ff8080816eb1afb8016ebb93818f1a4b .day 6, left_ff8080816eb1afb8016ebb93818f1a4b .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文
第二十九条　违反本条例第二十条第一款规定的，由县级人民政府水行政主管部门责令停止违法行为，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54a6401a05ad8f5191465 := inBand 10000 100000
theorem rule_ff8081819ff54a6401a05ad8f5191465 (fen : Nat) :
    fine_ff8081819ff54a6401a05ad8f5191465 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a05ad8f5191465 9999, fine_ff8081819ff54a6401a05ad8f5191465 10000, fine_ff8081819ff54a6401a05ad8f5191465 100000, fine_ff8081819ff54a6401a05ad8f5191465 100001) =
    (false, true, true, false) := by decide

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文
第四十三条　违反本条例第十三条第一款规定的，由县级以上人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施，可以按照以下规定处以罚款：
（一）开垦面积在一万平方米以下的，对个人处每平方米一元的罚款，对单位处每平方米一元以上五元以下的罚款；
（二）开垦面积一万平方米以上的，对个人处每平方米二元的罚款，对单位处每平方米五元以上十元以下的罚款。
罚款区间 · 「一元以上五元以下的罚款」
-/
def fine_ff8081819ff54a6401a05ae26c8414fb := inBand 100 500
theorem rule_ff8081819ff54a6401a05ae26c8414fb (fen : Nat) :
    fine_ff8081819ff54a6401a05ae26c8414fb fen = true ↔ 100 ≤ fen ∧ fen - 100 ≤ 400 :=
  offset_iff 100 500 fen (by decide)
example : (fine_ff8081819ff54a6401a05ae26c8414fb 99, fine_ff8081819ff54a6401a05ae26c8414fb 100, fine_ff8081819ff54a6401a05ae26c8414fb 500, fine_ff8081819ff54a6401a05ae26c8414fb 501) =
    (false, true, true, false) := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文
第七十八条　违反本条例第三十条第二款规定的，由生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05aee5d735fa1 := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a05aee5d735fa1 (fen : Nat) :
    fine_ff8081819ff541ea01a05aee5d735fa1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05aee5d735fa1 199999, fine_ff8081819ff541ea01a05aee5d735fa1 200000, fine_ff8081819ff541ea01a05aee5d735fa1 1000000, fine_ff8081819ff541ea01a05aee5d735fa1 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文
第四十条　违反本条例规定，擅自在江河、湖泊新建、改建或者扩大排污口的，由生态环境主管部门责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，处二万元以上十万元以下的罚款；情节严重的，处十万元以上五十万元以下的罚款，责令限制生产、停产整治。
入河（湖）排污口设置单位拒报或者谎报入河排污情况的，由县级以上人民政府生态环境主管部门或者其他依法行使监督管理权的部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05ae1a94050bc := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a05ae1a94050bc (fen : Nat) :
    fine_ff8081819ff54ab801a05ae1a94050bc fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05ae1a94050bc 1999999, fine_ff8081819ff54ab801a05ae1a94050bc 2000000, fine_ff8081819ff54ab801a05ae1a94050bc 20000000, fine_ff8081819ff54ab801a05ae1a94050bc 20000001) =
    (false, true, true, false) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文
第三十条　申请港口经营许可，应当向县级以上人民政府交通运输主管部门提出书面申请；县级以上人民政府交通运输主管部门应当自收到申请之日起三十日内作出许可或者不予许可的决定。予以许可的，颁发港口经营许可证；不予许可的，应当书面告知申请人并说明理由。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8081819ff541ea01a05ae027b65ee1 := remaining .day 30
theorem rule_ff8081819ff541ea01a05ae027b65ee1 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a05ae027b65ee1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff541ea01a05ae027b65ee1 .day 29, left_ff8081819ff541ea01a05ae027b65ee1 .day 30, left_ff8081819ff541ea01a05ae027b65ee1 .day 31, left_ff8081819ff541ea01a05ae027b65ee1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文
第四十二条　违反本条例第二十五条第二款规定，擅自移动、损毁、掩盖界桩、界牌和公告牌的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状，可以处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a05aec339e5140 := inBand 10000 100000
theorem rule_ff8081819ff54ab801a05aec339e5140 (fen : Nat) :
    fine_ff8081819ff54ab801a05aec339e5140 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a05aec339e5140 9999, fine_ff8081819ff54ab801a05aec339e5140 10000, fine_ff8081819ff54ab801a05aec339e5140 100000, fine_ff8081819ff54ab801a05aec339e5140 100001) =
    (false, true, true, false) := by decide

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文
第二十二条　法律援助人员应当自法律援助案件结案之日起30日内向法律援助机构报告，提交接受指派或者安排的函件、法律文书的副本或者复印件、办理情况报告等材料。
法律援助机构应当自收到法律援助人员提交材料之日起30日内进行审查。
期限余量 · 「自收到法律援助人员提交材料之日起30日内」
-/
def left_ff80818186266c7a01862f239b6b30ad := remaining .day 30
theorem rule_ff80818186266c7a01862f239b6b30ad (used : Nat) :
    (∃ r : Int, left_ff80818186266c7a01862f239b6b30ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818186266c7a01862f239b6b30ad .day 29, left_ff80818186266c7a01862f239b6b30ad .day 30, left_ff80818186266c7a01862f239b6b30ad .day 31, left_ff80818186266c7a01862f239b6b30ad .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文
第五十条　违反本条例第四十二条规定，卫星导航定位基准站建设单位未报备案的，给予警告，责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff808181927f0e7b0192b2fa50ff734c := inBand 10000000 30000000
theorem rule_ff808181927f0e7b0192b2fa50ff734c (fen : Nat) :
    fine_ff808181927f0e7b0192b2fa50ff734c fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff808181927f0e7b0192b2fa50ff734c 9999999, fine_ff808181927f0e7b0192b2fa50ff734c 10000000, fine_ff808181927f0e7b0192b2fa50ff734c 30000000, fine_ff808181927f0e7b0192b2fa50ff734c 30000001) =
    (false, true, true, false) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文
第二十一条　经营者通过会议营销、集中授课、健康讲座、专家义诊、电话推销、上门推销、免费检查、免费体验、赠送商品、免费或者低价旅游等方式，向老年人消费者推销声称具有治疗、保健、养生等功能产品的，老年人消费者有权自收到产品之日起七日内退货，且无需说明理由；但是，按照法律、法规和国家规定不适用无理由退货的情形除外。
期限余量 · 「自收到产品之日起七日内」
-/
def left_ff8081819e48b3aa019efc8467a24f4d := remaining .day 7
theorem rule_ff8081819e48b3aa019efc8467a24f4d (used : Nat) :
    (∃ r : Int, left_ff8081819e48b3aa019efc8467a24f4d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819e48b3aa019efc8467a24f4d .day 6, left_ff8081819e48b3aa019efc8467a24f4d .day 7, left_ff8081819e48b3aa019efc8467a24f4d .day 8, left_ff8081819e48b3aa019efc8467a24f4d .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文
第六十四条　违反本条例第三十二条规定，建设工程施工现场未按照国家消防技术标准配备消防设施、器材的，由消防救援机构责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181927f0e7b0196138661df4bf3 := inBand 500000 5000000
theorem rule_ff808181927f0e7b0196138661df4bf3 (fen : Nat) :
    fine_ff808181927f0e7b0196138661df4bf3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b0196138661df4bf3 499999, fine_ff808181927f0e7b0196138661df4bf3 500000, fine_ff808181927f0e7b0196138661df4bf3 5000000, fine_ff808181927f0e7b0196138661df4bf3 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文
第十二条　水产原、良种场的水产苗种生产许可证由省人民政府渔业行政主管部门审批发放；水产苗种生产许可证由县级人民政府渔业行政主管部门审批发放。
审批机关应当自收到申请材料之日起20日内进行审查，对符合条件的作出准予生产的行政许可决定；对不符合条件的，作出不予行政许可的书面决定并说明理由。
期限余量 · 「自收到申请材料之日起20日内」
-/
def left_ff8080816eb1afb8016ebb883a26173c := remaining .day 20
theorem rule_ff8080816eb1afb8016ebb883a26173c (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb883a26173c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eb1afb8016ebb883a26173c .day 19, left_ff8080816eb1afb8016ebb883a26173c .day 20, left_ff8080816eb1afb8016ebb883a26173c .day 21, left_ff8080816eb1afb8016ebb883a26173c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文
第三十一条　违反本条例第十三条第二款规定的，由湿地保护管理机构或者有关行政主管部门责令限期改正，恢复原状；逾期不改的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081819ff541ea01a05adc7d1b5e9c := inBand 50000 500000
theorem rule_ff8081819ff541ea01a05adc7d1b5e9c (fen : Nat) :
    fine_ff8081819ff541ea01a05adc7d1b5e9c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a05adc7d1b5e9c 49999, fine_ff8081819ff541ea01a05adc7d1b5e9c 50000, fine_ff8081819ff541ea01a05adc7d1b5e9c 500000, fine_ff8081819ff541ea01a05adc7d1b5e9c 500001) =
    (false, true, true, false) := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文
第五十条　建设单位依法与物业服务人订立的前期物业服务合同，业主委员会与业主大会依法选聘的物业服务人订立的物业服务合同，对业主具有法律约束力。
物业服务人应当自前期物业服务合同或者物业服务合同订立之日起三十日内，将合同报物业所在地县级人民政府住房和城乡建设主管部门备案。
期限余量 · 「自前期物业服务合同或者物业服务合同订立之日起三十日内」
-/
def left_ff8081819150444501915a3da75418da := remaining .day 30
theorem rule_ff8081819150444501915a3da75418da (used : Nat) :
    (∃ r : Int, left_ff8081819150444501915a3da75418da .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819150444501915a3da75418da .day 29, left_ff8081819150444501915a3da75418da .day 30, left_ff8081819150444501915a3da75418da .day 31, left_ff8081819150444501915a3da75418da .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文
第二十五条　违反本条例第十六条规定的，由县级以上人民政府卫生行政部门予以警告，没收其献血证件，并处以500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_4028abcc61277793016127d0d4f11084 := inBand 50000 500000
theorem rule_4028abcc61277793016127d0d4f11084 (fen : Nat) :
    fine_4028abcc61277793016127d0d4f11084 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc61277793016127d0d4f11084 49999, fine_4028abcc61277793016127d0d4f11084 50000, fine_4028abcc61277793016127d0d4f11084 500000, fine_4028abcc61277793016127d0d4f11084 500001) =
    (false, true, true, false) := by decide

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文
第六十四条　审判机关、检察机关办理生态环境诉讼案件或者参与处理环境事件，可以向行政机关或者有关单位提出司法建议或者检察建议，有关行政机关和单位应当在六十日内书面答复。
期限余量 · 「六十日内」
-/
def left_ff8081819ff54a6401a05add768e14a1 := remaining .day 60
theorem rule_ff8081819ff54a6401a05add768e14a1 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a05add768e14a1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819ff54a6401a05add768e14a1 .day 59, left_ff8081819ff54a6401a05add768e14a1 .day 60, left_ff8081819ff54a6401a05add768e14a1 .day 61, left_ff8081819ff54a6401a05add768e14a1 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文
第四十九条　对依法需主动公开的政府生态环境信息，县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当自信息形成或者变更之日起二十日内，通过政府网站主动公开，还可以通过公报、资料索取点、电子显示屏、广播电视、报刊等便于公众知晓的途径和方式予以公开。
期限余量 · 「自信息形成或者变更之日起二十日内」
-/
def left_ff8081819ff54ab801a05ad2484c4f13 := remaining .day 20
theorem rule_ff8081819ff54ab801a05ad2484c4f13 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a05ad2484c4f13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54ab801a05ad2484c4f13 .day 19, left_ff8081819ff54ab801a05ad2484c4f13 .day 20, left_ff8081819ff54ab801a05ad2484c4f13 .day 21, left_ff8081819ff54ab801a05ad2484c4f13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文
第八条　县级人民政府卫生行政部门应当自受理生活饮用水卫生许可证申请之日起20日内进行审查并作出决定。对符合条件的，颁发生活饮用水卫生许可证；对不符合条件的，作出不予行政许可的书面决定并说明理由。
期限余量 · 「自受理生活饮用水卫生许可证申请之日起20日内」
-/
def left_4028abcc61277793016127d92f3b1813 := remaining .day 20
theorem rule_4028abcc61277793016127d92f3b1813 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d92f3b1813 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127d92f3b1813 .day 19, left_4028abcc61277793016127d92f3b1813 .day 20, left_4028abcc61277793016127d92f3b1813 .day 21, left_4028abcc61277793016127d92f3b1813 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文
第四十四条　电梯检验检测机构应当自收到定期检验要求之日起十日内安排检验，在检验工作完成后十日内出具检验报告，并对检验结果负责。
期限余量 · 「自收到定期检验要求之日起十日内」
-/
def left_ff8081818d0c93b6018d116d1d111cc6 := remaining .day 10
theorem rule_ff8081818d0c93b6018d116d1d111cc6 (used : Nat) :
    (∃ r : Int, left_ff8081818d0c93b6018d116d1d111cc6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818d0c93b6018d116d1d111cc6 .day 9, left_ff8081818d0c93b6018d116d1d111cc6 .day 10, left_ff8081818d0c93b6018d116d1d111cc6 .day 11, left_ff8081818d0c93b6018d116d1d111cc6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文
第四十二条　违反本条例规定，销售种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等产品，未在销售场所或者网络销售平台显著位置以显著形式告知消费者的，由市场监督管理部门责令整改；拒不整改的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05aefd19a516f := inBand 100000 1000000
theorem rule_ff8081819ff54ab801a05aefd19a516f (fen : Nat) :
    fine_ff8081819ff54ab801a05aefd19a516f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05aefd19a516f 99999, fine_ff8081819ff54ab801a05aefd19a516f 100000, fine_ff8081819ff54ab801a05aefd19a516f 1000000, fine_ff8081819ff54ab801a05aefd19a516f 1000001) =
    (false, true, true, false) := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文
第二十五条　违反本条例第十九条第二项规定，造成畜禽遗传资源损失的，由省人民政府农业农村主管部门处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff808181927f12760196143e131f20dd := inBand 10000000 100000000
theorem rule_ff808181927f12760196143e131f20dd (fen : Nat) :
    fine_ff808181927f12760196143e131f20dd fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181927f12760196143e131f20dd 9999999, fine_ff808181927f12760196143e131f20dd 10000000, fine_ff808181927f12760196143e131f20dd 100000000, fine_ff808181927f12760196143e131f20dd 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文
第三十七条　违反本条例第三十四条第一款规定，管道企业未按照规定制定高后果区现场处置方案的，由县级以上人民政府管道保护主管部门责令限期改正；逾期不改正的，处以2万元以上10万元以下的罚款。
管道企业违反本条例规定的行为同时违反建设工程质量管理、安全生产、消防等其他法律、法规的，依照其他法律、法规的规定处罚。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_ff80818182ee3a4d0182f849e498235c := inBand 2000000 10000000
theorem rule_ff80818182ee3a4d0182f849e498235c (fen : Nat) :
    fine_ff80818182ee3a4d0182f849e498235c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818182ee3a4d0182f849e498235c 1999999, fine_ff80818182ee3a4d0182f849e498235c 2000000, fine_ff80818182ee3a4d0182f849e498235c 10000000, fine_ff80818182ee3a4d0182f849e498235c 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文
第五十六条　矿业权人故意报送虚假的矿产资源储量报告的，由县级以上人民政府自然资源主管部门没收违法所得，并处二十万元以上一百万元以下罚款；情节严重的，由原矿业权出让部门收回矿业权。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def fine_ff808181927f0e7b0196137e9c6e4ba2 := inBand 20000000 100000000
theorem rule_ff808181927f0e7b0196137e9c6e4ba2 (fen : Nat) :
    fine_ff808181927f0e7b0196137e9c6e4ba2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff808181927f0e7b0196137e9c6e4ba2 19999999, fine_ff808181927f0e7b0196137e9c6e4ba2 20000000, fine_ff808181927f0e7b0196137e9c6e4ba2 100000000, fine_ff808181927f0e7b0196137e9c6e4ba2 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文
第五十八条　市场信用信息提供单位及其工作人员违反本条例规定，有下列行为之一的，由负有监管职责的部门责令限期改正，没收违法所得；对单位处以5万元以上50万元以下罚款；对直接负责的主管人员和其他直接责任人员处以1万元以上10万元以下罚款；逾期不改正的，由有关部门依法予以处理：
（一）采集禁止采集的自然人、法人和非法人组织的市场信用信息，或者未经同意违法归集自然人市场信用信息的；
（二）将市场信用信息采集与其他服务捆绑，强迫或者变相强迫信用主体接受服务的；
（三）未履行保密义务以及超出法定或者约定范围公布、应用市场信用信息的；
（四）篡改、虚构、泄露、窃取市场信用信息的；
（五）违法提供或者出售市场信用信息的；
（六）侵害信用主体合法权益的其他行为。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff808181971b86bf019776e50e5c2f9d := inBand 1000000 10000000
theorem rule_ff808181971b86bf019776e50e5c2f9d (fen : Nat) :
    fine_ff808181971b86bf019776e50e5c2f9d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181971b86bf019776e50e5c2f9d 999999, fine_ff808181971b86bf019776e50e5c2f9d 1000000, fine_ff808181971b86bf019776e50e5c2f9d 10000000, fine_ff808181971b86bf019776e50e5c2f9d 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文
第四十二条　违反本条例第三十三条第二款规定的，由县级以上人民政府公安机关责令限期改正，逾期不改正的，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_ff8081817e008eb5017e2d72f31d73f7 := inBand 500000 2000000
theorem rule_ff8081817e008eb5017e2d72f31d73f7 (fen : Nat) :
    fine_ff8081817e008eb5017e2d72f31d73f7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081817e008eb5017e2d72f31d73f7 499999, fine_ff8081817e008eb5017e2d72f31d73f7 500000, fine_ff8081817e008eb5017e2d72f31d73f7 2000000, fine_ff8081817e008eb5017e2d72f31d73f7 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文
第三十一条　违反本条例第九条第二款规定的，责令改正，可以处二万元以上十万元以下的罚款；情节严重的，由发证机关吊销其许可证。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05ae337935f0d := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a05ae337935f0d (fen : Nat) :
    fine_ff8081819ff541ea01a05ae337935f0d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05ae337935f0d 1999999, fine_ff8081819ff541ea01a05ae337935f0d 2000000, fine_ff8081819ff541ea01a05ae337935f0d 10000000, fine_ff8081819ff541ea01a05ae337935f0d 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文
第十四条　除涉及国家秘密的事项以外，地方统计调查项目及其统计调查制度，应当自批准之日起10日内通过政府统计门户网站向社会公布。经国家统计局批准的，由省人民政府统计机构公布；经县级以上人民政府统计机构批准的，由审批机关公布。
期限余量 · 「自批准之日起10日内」
-/
def left_4028abcc612777930161282b707b6e6e := remaining .day 10
theorem rule_4028abcc612777930161282b707b6e6e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282b707b6e6e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161282b707b6e6e .day 9, left_4028abcc612777930161282b707b6e6e .day 10, left_4028abcc612777930161282b707b6e6e .day 11, left_4028abcc612777930161282b707b6e6e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文
第三十四条　违反本条例第十二条第二款规定，用水单位擅自停止使用节水设施的，由县级以上人民政府水行政主管部门责令限期改正；逾期未改正的，处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181927f12760192b32909a719eb := inBand 5000000 10000000
theorem rule_ff808181927f12760192b32909a719eb (fen : Nat) :
    fine_ff808181927f12760192b32909a719eb fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f12760192b32909a719eb 4999999, fine_ff808181927f12760192b32909a719eb 5000000, fine_ff808181927f12760192b32909a719eb 10000000, fine_ff808181927f12760192b32909a719eb 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文
第五十五条　从事节能咨询、设计、评估、检测、审计、认证等服务的机构提供虚假信息的，由节能主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05adf4c915ed5 := inBand 5000000 10000000
theorem rule_ff8081819ff541ea01a05adf4c915ed5 (fen : Nat) :
    fine_ff8081819ff541ea01a05adf4c915ed5 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05adf4c915ed5 4999999, fine_ff8081819ff541ea01a05adf4c915ed5 5000000, fine_ff8081819ff541ea01a05adf4c915ed5 10000000, fine_ff8081819ff541ea01a05adf4c915ed5 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文
第五十六条　违反本条例第十五条第一项至第三项规定的，由县级以上人民政府农业农村行政主管部门责令改正，没收使用的农药，使用者为茶叶生产企业、专业化病虫害防治服务组织和从事茶叶生产的农民专业合作经济组织等单位的，处以五万元以上十万元以下罚款，使用者为个人的，处以一万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181927f09310192b32ad5230ac3 := inBand 5000000 10000000
theorem rule_ff808181927f09310192b32ad5230ac3 (fen : Nat) :
    fine_ff808181927f09310192b32ad5230ac3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f09310192b32ad5230ac3 4999999, fine_ff808181927f09310192b32ad5230ac3 5000000, fine_ff808181927f09310192b32ad5230ac3 10000000, fine_ff808181927f09310192b32ad5230ac3 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文
第十四条　申请人、举荐人对不予确认的书面决定有异议的，可以自收到该书面决定之日起十日内，向上一级见义勇为确认机构申请复核。上一级见义勇为确认机构应当自收到复核申请之日起三十日内作出决定。
期限余量 · 「自收到复核申请之日起三十日内」
-/
def left_ff808181989c88400198a7cdce3f0de6 := remaining .day 30
theorem rule_ff808181989c88400198a7cdce3f0de6 (used : Nat) :
    (∃ r : Int, left_ff808181989c88400198a7cdce3f0de6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181989c88400198a7cdce3f0de6 .day 29, left_ff808181989c88400198a7cdce3f0de6 .day 30, left_ff808181989c88400198a7cdce3f0de6 .day 31, left_ff808181989c88400198a7cdce3f0de6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文
第三十五条　违反本条例第十条、第十一条规定的，责令停止违法行为，没收违法所得和违法制造、销售、安装、使用的计量器具，并可处以五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff8081818d0c93b6018d116d071a1cbd := inBand 50000 300000
theorem rule_ff8081818d0c93b6018d116d071a1cbd (fen : Nat) :
    fine_ff8081818d0c93b6018d116d071a1cbd fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081818d0c93b6018d116d071a1cbd 49999, fine_ff8081818d0c93b6018d116d071a1cbd 50000, fine_ff8081818d0c93b6018d116d071a1cbd 300000, fine_ff8081818d0c93b6018d116d071a1cbd 300001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文
第八十四条　违反本条例第五十八条第二款规定的，责令停止违法行为，恢复原状；造成严重后果的，处五万元以上五十万元以下的罚款；情节严重，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a05aea64f81575 := inBand 5000000 50000000
theorem rule_ff8081819ff54a6401a05aea64f81575 (fen : Nat) :
    fine_ff8081819ff54a6401a05aea64f81575 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a05aea64f81575 4999999, fine_ff8081819ff54a6401a05aea64f81575 5000000, fine_ff8081819ff54a6401a05aea64f81575 50000000, fine_ff8081819ff54a6401a05aea64f81575 50000001) =
    (false, true, true, false) := by decide

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文
第四十七条　违反本条例第三十三条第三款规定的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54a6401a05ae3f52c1506 := inBand 10000000 100000000
theorem rule_ff8081819ff54a6401a05ae3f52c1506 (fen : Nat) :
    fine_ff8081819ff54a6401a05ae3f52c1506 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54a6401a05ae3f52c1506 9999999, fine_ff8081819ff54a6401a05ae3f52c1506 10000000, fine_ff8081819ff54a6401a05ae3f52c1506 100000000, fine_ff8081819ff54a6401a05ae3f52c1506 100000001) =
    (false, true, true, false) := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文
第六条　单位和个人购买的机动车，应当自购买之日起30日内申请注册登记。
非本省注册登记的机动车，在本省驻点经营道路货物运输30日以上的，应当到营运地的县级以上道路运输管理机构和公安机关交通管理部门进行登记，并接受管理。
期限余量 · 「自购买之日起30日内」
-/
def left_ff8081818d0c93b6018d11636d971c55 := remaining .day 30
theorem rule_ff8081818d0c93b6018d11636d971c55 (used : Nat) :
    (∃ r : Int, left_ff8081818d0c93b6018d11636d971c55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d0c93b6018d11636d971c55 .day 29, left_ff8081818d0c93b6018d11636d971c55 .day 30, left_ff8081818d0c93b6018d11636d971c55 .day 31, left_ff8081818d0c93b6018d11636d971c55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文
第四十九条　违反本条例第十五条、第二十六条规定的，由县级以上人民政府道路运输管理机构责令改正，处三百元以上二千元以下罚款。
罚款区间 · 「三百元以上二千元以下罚款」
-/
def fine_ff8081818d0c93b6018d1164fff41c67 := inBand 30000 200000
theorem rule_ff8081818d0c93b6018d1164fff41c67 (fen : Nat) :
    fine_ff8081818d0c93b6018d1164fff41c67 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (fine_ff8081818d0c93b6018d1164fff41c67 29999, fine_ff8081818d0c93b6018d1164fff41c67 30000, fine_ff8081818d0c93b6018d1164fff41c67 200000, fine_ff8081818d0c93b6018d1164fff41c67 200001) =
    (false, true, true, false) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文
第二十条　新设立的单位需要邮政服务的，当地邮政企业或者其分支机构应当为其办理投递登记手续。对具备邮件投递条件的，当地邮政企业或者其分支机构应当自办理投递登记手续之日起七日内开始提供投递服务；对不具备投递条件的，可以协商邮件投递地址。
单位用户更改名称、变更地址的，应当及时书面通知当地邮政企业或者其分支机构，或者办理邮件改寄新址手续。
期限余量 · 「自办理投递登记手续之日起七日内」
-/
def left_ff8081819aedd759019b11d604a61f61 := remaining .day 7
theorem rule_ff8081819aedd759019b11d604a61f61 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd759019b11d604a61f61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819aedd759019b11d604a61f61 .day 6, left_ff8081819aedd759019b11d604a61f61 .day 7, left_ff8081819aedd759019b11d604a61f61 .day 8, left_ff8081819aedd759019b11d604a61f61 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文
第四十条　违反本条例第十四条第二款规定的，由县级以上人民政府野生动物保护主管部门责令停止违法行为，限期改正；拒不改正的，处一百元以上五百元以下罚款。造成损失的，依法赔偿。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819aedd63e019b117ec9357d72 := inBand 10000 50000
theorem rule_ff8081819aedd63e019b117ec9357d72 (fen : Nat) :
    fine_ff8081819aedd63e019b117ec9357d72 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819aedd63e019b117ec9357d72 9999, fine_ff8081819aedd63e019b117ec9357d72 10000, fine_ff8081819aedd63e019b117ec9357d72 50000, fine_ff8081819aedd63e019b117ec9357d72 50001) =
    (false, true, true, false) := by decide

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文
第三十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府防震减灾工作主管部门或者机构责令停止违法行为，限期恢复原状或者采取其他补救措施；情节严重的，对单位处以2万元以上20万元以下罚款；对个人处以200元以上2000元以下罚款：
（一）破坏地震监测设施、危害地震观测环境的；
（二）未按照要求增建抗干扰设施或者新建地震监测设施的。
罚款区间 · 「200元以上2000元以下罚款」
-/
def fine_ff8080816eb1afb8016ebf8414875427 := inBand 20000 200000
theorem rule_ff8080816eb1afb8016ebf8414875427 (fen : Nat) :
    fine_ff8080816eb1afb8016ebf8414875427 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf8414875427 19999, fine_ff8080816eb1afb8016ebf8414875427 20000, fine_ff8080816eb1afb8016ebf8414875427 200000, fine_ff8080816eb1afb8016ebf8414875427 200001) =
    (false, true, true, false) := by decide

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文
第五十二条　违反本条例第四十四条规定,情节轻微的，由县级以上人民政府文化主管部门给予警告，责令改正；造成不良影响的,责令消除影响，并处以1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_4028abcc612777930161282c1b766f2b := inBand 1000000 10000000
theorem rule_4028abcc612777930161282c1b766f2b (fen : Nat) :
    fine_4028abcc612777930161282c1b766f2b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161282c1b766f2b 999999, fine_4028abcc612777930161282c1b766f2b 1000000, fine_4028abcc612777930161282c1b766f2b 10000000, fine_4028abcc612777930161282c1b766f2b 10000001) =
    (false, true, true, false) := by decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文
第三十八条　县级以上人民代表大会财政经济委员会、常务委员会预算审查监督有关工作机构收到本级决算草案之日起7日内提出审查结果报告或者初步审查意见。
期限余量 · 「7日内」
-/
def left_4028abcc612777930161282a444a6d2a := remaining .day 7
theorem rule_4028abcc612777930161282a444a6d2a (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282a444a6d2a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161282a444a6d2a .day 6, left_4028abcc612777930161282a444a6d2a .day 7, left_4028abcc612777930161282a444a6d2a .day 8, left_4028abcc612777930161282a444a6d2a .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文
第三十条　风景名胜区内的临时建设活动，应当严格控制，未经批准不得进行临时建设。
确需进行临时建设的，应当经风景名胜区管理机构审核后，依法办理审批手续。
风景名胜区内的临时性建筑物使用期限届满，该建筑物所有权人应当自届满之日起30日内拆除。
禁止在批准的临时用地上建设永久性建筑物、构筑物和其他设施。
期限余量 · 「自届满之日起30日内」
-/
def left_ff808181927f1276019300dd4a3d474b := remaining .day 30
theorem rule_ff808181927f1276019300dd4a3d474b (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019300dd4a3d474b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f1276019300dd4a3d474b .day 29, left_ff808181927f1276019300dd4a3d474b .day 30, left_ff808181927f1276019300dd4a3d474b .day 31, left_ff808181927f1276019300dd4a3d474b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文
第七十四条　违反本条例第十六条规定的，由市场监督管理部门责令改正，给予警告；拒不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081818c24e05b018ced5d5c3b748f := inBand 200000 2000000
theorem rule_ff8081818c24e05b018ced5d5c3b748f (fen : Nat) :
    fine_ff8081818c24e05b018ced5d5c3b748f fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081818c24e05b018ced5d5c3b748f 199999, fine_ff8081818c24e05b018ced5d5c3b748f 200000, fine_ff8081818c24e05b018ced5d5c3b748f 2000000, fine_ff8081818c24e05b018ced5d5c3b748f 2000001) =
    (false, true, true, false) := by decide

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文
第二十六条　违反本条例第七条、第八条、第十五条规定，有下列情形之一的，由县级以上人民政府市场监管部门责令改正，处以5000元以上5万元以下罚款；情节严重的，责令停产停业整顿，直至吊销食盐定点批发企业证书：
（一）食盐定点批发企业超出食盐定点批发企业证书核定的区域销售食盐的；
（二）食盐定点批发企业未按照本条例规定保存采购、销售记录的；
（三）将工业用盐、饲料添加剂氯化钠和其他非食用盐作为食盐进行销售的。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_ff8081818364d9030183c637a7976fb6 := inBand 500000 5000000
theorem rule_ff8081818364d9030183c637a7976fb6 (fen : Nat) :
    fine_ff8081818364d9030183c637a7976fb6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818364d9030183c637a7976fb6 499999, fine_ff8081818364d9030183c637a7976fb6 500000, fine_ff8081818364d9030183c637a7976fb6 5000000, fine_ff8081818364d9030183c637a7976fb6 5000001) =
    (false, true, true, false) := by decide

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文
第三十二条　单位和个人认为高新技术产业发展项目和省级高新技术企业的认定过程或者结果不符合有关规定的，可以向省人民政府有关部门申诉。省人民政府有关部门应当自接到申诉之日起30日内处理，并将处理结果书面告知申诉人。
期限余量 · 「自接到申诉之日起30日内」
-/
def left_4028abcc61277793016127dc0d8b1ad8 := remaining .day 30
theorem rule_4028abcc61277793016127dc0d8b1ad8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dc0d8b1ad8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127dc0d8b1ad8 .day 29, left_4028abcc61277793016127dc0d8b1ad8 .day 30, left_4028abcc61277793016127dc0d8b1ad8 .day 31, left_4028abcc61277793016127dc0d8b1ad8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文
第五十九条　违反本条例第二十一条第一款第一项、第七项规定的，责令交纳车辆通行费，可以处以应交车辆通行费1倍以上5倍以下罚款。
违反本条例第二十一条第一款第二项、第三项、第四项、第六项规定的，责令改正，处以一千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818d0c9751018d1167b31a1173 := inBand 1000000 3000000
theorem rule_ff8081818d0c9751018d1167b31a1173 (fen : Nat) :
    fine_ff8081818d0c9751018d1167b31a1173 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818d0c9751018d1167b31a1173 999999, fine_ff8081818d0c9751018d1167b31a1173 1000000, fine_ff8081818d0c9751018d1167b31a1173 3000000, fine_ff8081818d0c9751018d1167b31a1173 3000001) =
    (false, true, true, false) := by decide

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文
第三十四条　违反本条例第二十四条规定的，由有关水行政主管部门责令停止违法行为，对个人处一千元以上五千元以下的罚款，对单位处一万元以上八万元以下的罚款。
罚款区间 · 「一万元以上八万元以下的罚款」
-/
def fine_ff8081819ff541ea01a05ad81f595e5c := inBand 1000000 8000000
theorem rule_ff8081819ff541ea01a05ad81f595e5c (fen : Nat) :
    fine_ff8081819ff541ea01a05ad81f595e5c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 7000000 :=
  offset_iff 1000000 8000000 fen (by decide)
example : (fine_ff8081819ff541ea01a05ad81f595e5c 999999, fine_ff8081819ff541ea01a05ad81f595e5c 1000000, fine_ff8081819ff541ea01a05ad81f595e5c 8000000, fine_ff8081819ff541ea01a05ad81f595e5c 8000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
