import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文
第三十四条　在工程保护范围内，有下列情形之一，经专业机构评估危害工程安全运行的，由工程沿线县以上水行政主管部门责令停止违法行为，恢复原状或者采取补救措施；逾期不恢复原状或者不采取补救措施的，由水行政主管部门组织代为恢复原状或者采取补救措施，所需费用及造成的直接经济损失由违法单位或者个人承担，并按照下列规定处罚：
（一）在输水隧洞保护范围内爆破、钻探、采矿（石、砂）、挖塘的，处三万元以上五万元以下罚款；
（二）在地下输水管道保护范围内爆破、钻探、采矿（石、砂）、取土、打井、挖塘、修建坟墓、弃置渣土、兴建建筑物或者构筑物的，处一万元以上二万元以下罚款；
（三）在穿越河道的输水隧洞、地下输水管道保护范围内爆破、挖砂、取土、堆积大宗物料、改变河道的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff80808171e9e181017202c23e8b3282 := inBand 1000000 2000000
theorem rule_ff80808171e9e181017202c23e8b3282 (fen : Nat) :
    fine_ff80808171e9e181017202c23e8b3282 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff80808171e9e181017202c23e8b3282 999999, fine_ff80808171e9e181017202c23e8b3282 1000000, fine_ff80808171e9e181017202c23e8b3282 2000000, fine_ff80808171e9e181017202c23e8b3282 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文
第五十九条　违反国家有关法律、法规及本条例规定，中医（专长）医师超出注册的执业范围从事医疗活动的，由中医药主管部门责令暂停六个月以上一年以下执业活动，并处一万元以上三万元以下罚款；情节严重的，吊销执业证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818c00dae5018c1fe608a873ea := inBand 1000000 3000000
theorem rule_ff8081818c00dae5018c1fe608a873ea (fen : Nat) :
    fine_ff8081818c00dae5018c1fe608a873ea fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c00dae5018c1fe608a873ea 999999, fine_ff8081818c00dae5018c1fe608a873ea 1000000, fine_ff8081818c00dae5018c1fe608a873ea 3000000, fine_ff8081818c00dae5018c1fe608a873ea 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文
第二十五条　经营性人力资源服务机构设立分支机构的，应当自市场主体登记办理完毕之日起十五日内，书面报告分支机构所在地人力资源社会保障行政部门。
期限余量 · 「自市场主体登记办理完毕之日起十五日内」
-/
def left_ff808181927f12760193ec6834103779 := remaining .day 15
theorem rule_ff808181927f12760193ec6834103779 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193ec6834103779 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760193ec6834103779 .day 14, left_ff808181927f12760193ec6834103779 .day 15, left_ff808181927f12760193ec6834103779 .day 16, left_ff808181927f12760193ec6834103779 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文
第十四条　承办单位对所承办的代表建议、批评和意见，应当及时研究办理。对不属于本单位职权范围内的建议、批评和意见，原承办单位应当在收到后十日内向交办机关说明情况，经同意后及时退回，再由交办机关重新确定承办单位。各承办单位不得自行转交。
期限余量 · 「十日内」
-/
def left_4028abcc612777930161285f760e1ea5 := remaining .day 10
theorem rule_4028abcc612777930161285f760e1ea5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285f760e1ea5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161285f760e1ea5 .day 9, left_4028abcc612777930161285f760e1ea5 .day 10, left_4028abcc612777930161285f760e1ea5 .day 11, left_4028abcc612777930161285f760e1ea5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文
第六十九条　地方性法规、自治条例和单行条例，应当在公布后的三十日内由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
自治条例、单行条例报送备案时，应当说明对法律、行政法规、地方性法规作出变通的情况。
期限余量 · 「三十日内」
-/
def left_ff8081818def4e1c018df7f32e8d00d7 := remaining .day 30
theorem rule_ff8081818def4e1c018df7f32e8d00d7 (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018df7f32e8d00d7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818def4e1c018df7f32e8d00d7 .day 29, left_ff8081818def4e1c018df7f32e8d00d7 .day 30, left_ff8081818def4e1c018df7f32e8d00d7 .day 31, left_ff8081818def4e1c018df7f32e8d00d7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文
第四十条　变更工资专项集体合同的，应当按照本条例规定的协商程序办理，并报送人力资源和社会保障主管部门，同时报送上一级企业代表组织和上一级工会。
解除工资专项集体合同的，双方自签字之日起十日内由企业方报送人力资源和社会保障主管部门备案。
期限余量 · 「自签字之日起十日内」
-/
def left_4028abcc6127779301612806044747b2 := remaining .day 10
theorem rule_4028abcc6127779301612806044747b2 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612806044747b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612806044747b2 .day 9, left_4028abcc6127779301612806044747b2 .day 10, left_4028abcc6127779301612806044747b2 .day 11, left_4028abcc6127779301612806044747b2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文
第二十六条　省、市、县人民政府及其有关部门应当依托在线政务服务平台，将制定涉及市场主体的规划、产业、税费、融资、奖励、补贴、创业、创新、人才、市场等政策，自发布之日起3日内在平台集中公开，建立涉企政策辅导机制，通过宣传、解读和接受咨询等多种形式，及时为市场主体提供涉企政策服务。
期限余量 · 「自发布之日起3日内」
-/
def left_ff80818189e35e49018a1b15e5757fde := remaining .day 3
theorem rule_ff80818189e35e49018a1b15e5757fde (used : Nat) :
    (∃ r : Int, left_ff80818189e35e49018a1b15e5757fde .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818189e35e49018a1b15e5757fde .day 2, left_ff80818189e35e49018a1b15e5757fde .day 3, left_ff80818189e35e49018a1b15e5757fde .day 4, left_ff80818189e35e49018a1b15e5757fde .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文
第三十四条　违反本条例规定，代理记账机构不按照国家统一的会计制度进行会计核算，由财政部门责令限期改正，没收违法所得，可以对代理记账机构处3000元以上5万元以下的罚款；对直接负责的主管人员和其他直接责任人员，可以并处2000元以上2万元以下的罚款；逾期不改正的，暂停代理记账业务；情节严重的，吊销代理记账许可证。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def fine_4028abcc612777930161280214fb43a6 := inBand 200000 2000000
theorem rule_4028abcc612777930161280214fb43a6 (fen : Nat) :
    fine_4028abcc612777930161280214fb43a6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161280214fb43a6 199999, fine_4028abcc612777930161280214fb43a6 200000, fine_4028abcc612777930161280214fb43a6 2000000, fine_4028abcc612777930161280214fb43a6 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文
第三十二条　经营者违反本条例规定，明知或者应知其他经营者实施混淆行为仍为其提供便利条件的，由监督检查部门责令停止违法行为，没收违法所得，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818c00e12e018c1ff0d50764ec := inBand 1000000 5000000
theorem rule_ff8081818c00e12e018c1ff0d50764ec (fen : Nat) :
    fine_ff8081818c00e12e018c1ff0d50764ec fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818c00e12e018c1ff0d50764ec 999999, fine_ff8081818c00e12e018c1ff0d50764ec 1000000, fine_ff8081818c00e12e018c1ff0d50764ec 5000000, fine_ff8081818c00e12e018c1ff0d50764ec 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文
第四十二条　高危体育项目经营者违反本条例规定，变更单位名称、住所、法定代表人、经营范围等，未向原许可机关办理变更登记的，或者停业、复业，未向原审批部门办理停业、复业登记的，由体育行政部门责令改正；拒不改正的，由体育行政部门给予两千元以上一万元以下罚款。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def fine_ff80808171e9e18101723ae40ada59ec := inBand 200000 1000000
theorem rule_ff80808171e9e18101723ae40ada59ec (fen : Nat) :
    fine_ff80808171e9e18101723ae40ada59ec fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808171e9e18101723ae40ada59ec 199999, fine_ff80808171e9e18101723ae40ada59ec 200000, fine_ff80808171e9e18101723ae40ada59ec 1000000, fine_ff80808171e9e18101723ae40ada59ec 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第三十八条　违反本条例第十三条规定，未经批准擅自施工的，交通运输主管部门可以责令停止施工，并可以处5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_ff8081817b149d62017b2e5424dc2d47 := inBand 500000 5000000
theorem rule_ff8081817b149d62017b2e5424dc2d47 (fen : Nat) :
    fine_ff8081817b149d62017b2e5424dc2d47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817b149d62017b2e5424dc2d47 499999, fine_ff8081817b149d62017b2e5424dc2d47 500000, fine_ff8081817b149d62017b2e5424dc2d47 5000000, fine_ff8081817b149d62017b2e5424dc2d47 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文
第十四条　犬只收容场所收容走失犬只的，应当予以登记，并自犬只被收容之日起三个工作日内，通知或者公告养犬人认领。养犬人应当自收到通知或者公告发布之日起十五日内，到犬只收容场所认领。
期限余量 · 「自收到通知或者公告发布之日起十五日内」
-/
def left_4028abcc6127779301612805edfc479d := remaining .day 15
theorem rule_4028abcc6127779301612805edfc479d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612805edfc479d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612805edfc479d .day 14, left_4028abcc6127779301612805edfc479d .day 15, left_4028abcc6127779301612805edfc479d .day 16, left_4028abcc6127779301612805edfc479d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文
第七十九条　违反本条例规定，养老服务机构歧视、恐吓、谩骂、侮辱、殴打、虐待、遗弃老年人的，由民政部门责令限期改正，给予警告；情节严重的，处一万元以上三万元以下罚款。
养老服务机构及其工作人员有侵害老年人人身和财产权益行为的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任，并对相关责任人依法实施行业禁入措施。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff54ab801a09458b3e30917 := inBand 1000000 3000000
theorem rule_ff8081819ff54ab801a09458b3e30917 (fen : Nat) :
    fine_ff8081819ff54ab801a09458b3e30917 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a09458b3e30917 999999, fine_ff8081819ff54ab801a09458b3e30917 1000000, fine_ff8081819ff54ab801a09458b3e30917 3000000, fine_ff8081819ff54ab801a09458b3e30917 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文
第三十一条　违反本条例规定，不符合规定执业条件的，应当责令其停业整顿三个月至六个月，或者吊销其动物诊疗许可证，可以并处5000元以上3万元以下罚款。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def fine_4028abcc612777930161285ca30f1be1 := inBand 500000 3000000
theorem rule_4028abcc612777930161285ca30f1be1 (fen : Nat) :
    fine_4028abcc612777930161285ca30f1be1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc612777930161285ca30f1be1 499999, fine_4028abcc612777930161285ca30f1be1 500000, fine_4028abcc612777930161285ca30f1be1 3000000, fine_4028abcc612777930161285ca30f1be1 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文
第十七条　省农业机械化行政主管部门对委托推广鉴定审查通过的农业机械应当在媒体上公告，并自公告之日起10日内颁发国务院农业行政主管部门统一印制的农业机械推广鉴定证书和推广鉴定标志，实施检测的农业机械试验鉴定机构应当一并公布检测结果。
禁止伪造、使用过期的农业机械推广鉴定证书、标志。
期限余量 · 「自公告之日起10日内」
-/
def left_4028abcc6127779301612853ff42138b := remaining .day 10
theorem rule_4028abcc6127779301612853ff42138b (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612853ff42138b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612853ff42138b .day 9, left_4028abcc6127779301612853ff42138b .day 10, left_4028abcc6127779301612853ff42138b .day 11, left_4028abcc6127779301612853ff42138b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文
第二十四条　当事人一方要求变更或者解除合同，应当以书面形式通知对方，对方自接到通知之日起10日内必须答复，除当事人另有书面约定外，逾期不答复的视为同意；造成经济损失的，由责任方承担。
期限余量 · 「自接到通知之日起10日内」
-/
def left_ff80808176d5d4d80176d6335cef00b7 := remaining .day 10
theorem rule_ff80808176d5d4d80176d6335cef00b7 (used : Nat) :
    (∃ r : Int, left_ff80808176d5d4d80176d6335cef00b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80808176d5d4d80176d6335cef00b7 .day 9, left_ff80808176d5d4d80176d6335cef00b7 .day 10, left_ff80808176d5d4d80176d6335cef00b7 .day 11, left_ff80808176d5d4d80176d6335cef00b7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文
第三十七条　违反本条例规定，破坏或者擅自移动保护标志的，由农业农村主管部门责令停止违法行为，可以并处五百元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818b2884d0018b3783427d1b53 := inBand 50000 500000
theorem rule_ff8081818b2884d0018b3783427d1b53 (fen : Nat) :
    fine_ff8081818b2884d0018b3783427d1b53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818b2884d0018b3783427d1b53 49999, fine_ff8081818b2884d0018b3783427d1b53 50000, fine_ff8081818b2884d0018b3783427d1b53 500000, fine_ff8081818b2884d0018b3783427d1b53 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文
第十四条　劳动保障行政部门可以根据需要向用人单位下达劳动监察询问通知书。用人单位自收到询问通知书之日起10日内作出答复。
期限余量 · 「自收到询问通知书之日起10日内」
-/
def left_4028abcc6127779301612866c70f258d := remaining .day 10
theorem rule_4028abcc6127779301612866c70f258d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612866c70f258d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612866c70f258d .day 9, left_4028abcc6127779301612866c70f258d .day 10, left_4028abcc6127779301612866c70f258d .day 11, left_4028abcc6127779301612866c70f258d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文
第二十条　医疗废物集中处置单位违反本条例规定，拒绝接收符合接收条件的医疗废物，或者接收无专用包装物、容器以及标识不清的医疗废物的，由生态环境主管部门责令限期改正，给予警告，可以并处5000元以下的罚款；逾期不改正的，处5000元以上3万元以下的罚款。
罚款区间 · 「5000元以上3万元以下的罚款」
-/
def fine_ff8081817c26c588017c305b3d6028e3 := inBand 500000 3000000
theorem rule_ff8081817c26c588017c305b3d6028e3 (fen : Nat) :
    fine_ff8081817c26c588017c305b3d6028e3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081817c26c588017c305b3d6028e3 499999, fine_ff8081817c26c588017c305b3d6028e3 500000, fine_ff8081817c26c588017c305b3d6028e3 3000000, fine_ff8081817c26c588017c305b3d6028e3 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文
第二十三条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向选区所在地基层人民法院起诉，人民法院应当在选举日前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff8081819dba131e019dd1d3a4494f7e := remaining .day 3
theorem rule_ff8081819dba131e019dd1d3a4494f7e (used : Nat) :
    (∃ r : Int, left_ff8081819dba131e019dd1d3a4494f7e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819dba131e019dd1d3a4494f7e .day 2, left_ff8081819dba131e019dd1d3a4494f7e .day 3, left_ff8081819dba131e019dd1d3a4494f7e .day 4, left_ff8081819dba131e019dd1d3a4494f7e .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文
第二十二条　违反本条例第十二条第一款规定，经营者未能在查获之日起三日内提供相关进口商品合法来源凭证的，由工商或者食品药品监督等有管辖权的行政管理部门按照各自职责，没收相关进口商品及其已经销售货款，并处商品货值金额百分之三十的罚款。法律、法规另有规定的，从其规定。
前款所称的货值金额，是指当事人经营的无合法来源凭证的进口商品价值，包括已销售和未销售商品价值。已销售商品价值，按照实际销售价格计算；未销售商品价值，按照标价或者已经查清的无合法来源凭证的进口商品的实际销售平均价格计算。无合法来源凭证的进口商品没有标价或者无法查清其实际销售价格的，委托价格鉴定机构进行价格鉴定。
期限余量 · 「三日内」
-/
def left_4028abcc61277793016127fee4854019 := remaining .day 3
theorem rule_4028abcc61277793016127fee4854019 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fee4854019 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127fee4854019 .day 2, left_4028abcc61277793016127fee4854019 .day 3, left_4028abcc61277793016127fee4854019 .day 4, left_4028abcc61277793016127fee4854019 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文
第十三条　禁止任何单位和个人擅自采掘化石。
科研机构、高等院校、化石博物馆等单位为了科学研究目的，需要采掘化石的，应当符合国务院《古生物化石保护条例》规定的条件，在向省国土资源行政管理部门提出申请时提交其符合规定条件的证明材料以及发掘项目概况、发掘方案、发掘标本保存方案和发掘区自然生态条件恢复方案。发掘方案、发掘标本保存方案和发掘区自然生态条件恢复方案切实可行的，予以批准；对不符合条件的，书面通知申请单位并说明理由。省国土资源行政管理部门应当自受理申请之日起三十个工作日内完成审查，并听取古生物专家的意见。
期限余量 · 「自受理申请之日起三十个工作日内」
-/
def left_ff8080816eb1afb8016ec0adb1b508bd := remaining .workday 30
theorem rule_ff8080816eb1afb8016ec0adb1b508bd (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0adb1b508bd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8080816eb1afb8016ec0adb1b508bd .workday 29, left_ff8080816eb1afb8016ec0adb1b508bd .workday 30, left_ff8080816eb1afb8016ec0adb1b508bd .workday 31, left_ff8080816eb1afb8016ec0adb1b508bd .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第四十二条　侦查机关设立鉴定机构的，应当将鉴定机构、鉴定人的材料报送省司法行政部门备案登记，省司法行政部门应当统一编入鉴定机构和鉴定人名册并予公告。备案登记事项发生变化的，设立机关应当自备案登记事项发生变化之日起三十日内，将变动事项书面报送省司法行政部门。
期限余量 · 「自备案登记事项发生变化之日起三十日内」
-/
def left_2c90e5bb681ce128016882a0b3301755 := remaining .day 30
theorem rule_2c90e5bb681ce128016882a0b3301755 (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce128016882a0b3301755 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb681ce128016882a0b3301755 .day 29, left_2c90e5bb681ce128016882a0b3301755 .day 30, left_2c90e5bb681ce128016882a0b3301755 .day 31, left_2c90e5bb681ce128016882a0b3301755 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文
第九条　接收登记机构应当自收到备案文件之日起十日内进行形式审查，对符合法定范围、备案文件齐全、符合格式标准和要求的，予以接收登记，根据规范性文件内容分送有关专门委员会、常务委员会工作机构进行审查，并同时送法制工作机构。
对不符合法定范围、备案文件不齐全或者不符合格式标准和要求的，予以退回并说明理由。对备案文件不齐全或者不符合格式标准和要求的，制定机关应当自收到退回通知之日起十日内补充报送或者重新报送备案。
期限余量 · 「自收到备案文件之日起十日内」
-/
def left_ff808181927f0e7b0193255aafa76d97 := remaining .day 10
theorem rule_ff808181927f0e7b0193255aafa76d97 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193255aafa76d97 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0e7b0193255aafa76d97 .day 9, left_ff808181927f0e7b0193255aafa76d97 .day 10, left_ff808181927f0e7b0193255aafa76d97 .day 11, left_ff808181927f0e7b0193255aafa76d97 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文
第六十五条　违反本条例规定，危险废物鉴别单位在危险废物鉴别工作中弄虚作假的，由生态环境主管部门责令改正，处十万元以上五十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181927f0931019325530cb6751c := inBand 1000000 5000000
theorem rule_ff808181927f0931019325530cb6751c (fen : Nat) :
    fine_ff808181927f0931019325530cb6751c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0931019325530cb6751c 999999, fine_ff808181927f0931019325530cb6751c 1000000, fine_ff808181927f0931019325530cb6751c 5000000, fine_ff808181927f0931019325530cb6751c 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文
第三十条　转供水或者未经批准擅自改变取水用途的，由水行政主管部门责令改正，并处两万元以上八万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「两万元以上八万元以下罚款」
-/
def fine_ff80808171e9e181017202bdcc10323c := inBand 2000000 8000000
theorem rule_ff80808171e9e181017202bdcc10323c (fen : Nat) :
    fine_ff80808171e9e181017202bdcc10323c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (fine_ff80808171e9e181017202bdcc10323c 1999999, fine_ff80808171e9e181017202bdcc10323c 2000000, fine_ff80808171e9e181017202bdcc10323c 8000000, fine_ff80808171e9e181017202bdcc10323c 8000001) =
    (false, true, true, false) := by decide

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文
第十八条　承储企业违反本条例，有下列行为之一的，由粮食和储备行政管理部门责令限期改正，给予警告，逾期未改正的，处五万元以上二十万元以下罚款；情节严重的，并处二十万元以上五十万元以下罚款，取消其承储资格；对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）入库的地方储备粮不符合收储、轮换计划规定的质量要求的；
（二）未定期对地方储备粮进行质量和品质检验的或者未按规定进行粮食出库质量安全检验的；
（三）未建立地方储备粮质量安全档案的；
（四）未定期进行安全检查和隐患整治的；
（五）发现地方储备粮的数量、质量和储存安全等方面的问题不及时处理或者报告的。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff8081817b14a0ad017b299e541d1f44 := inBand 20000000 50000000
theorem rule_ff8081817b14a0ad017b299e541d1f44 (fen : Nat) :
    fine_ff8081817b14a0ad017b299e541d1f44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081817b14a0ad017b299e541d1f44 19999999, fine_ff8081817b14a0ad017b299e541d1f44 20000000, fine_ff8081817b14a0ad017b299e541d1f44 50000000, fine_ff8081817b14a0ad017b299e541d1f44 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文
第二十六条　违反本条例规定，未按期如实报告矿山地质环境状况的，由县以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff8081818c00dae5018c1ff8f0507480 := inBand 100000 500000
theorem rule_ff8081818c00dae5018c1ff8f0507480 (fen : Nat) :
    fine_ff8081818c00dae5018c1ff8f0507480 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818c00dae5018c1ff8f0507480 99999, fine_ff8081818c00dae5018c1ff8f0507480 100000, fine_ff8081818c00dae5018c1ff8f0507480 500000, fine_ff8081818c00dae5018c1ff8f0507480 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第十六条　供热单位不得擅自停业、歇业。确需停业或者歇业的，供热单位应当在供热期开始六个月前向市供热行政主管部门提出申请。市供热行政主管部门应当自收到申请之日起二十日内作出是否批准的决定。准予停业或者歇业的，应当撤回供热经营许可证，并对供热范围内的用户用热作出妥善安排；不准予停业或者歇业的，应当书面说明理由。
供热单位转让供热设施经营权的，应当向市供热行政主管部门提出申请，经批准后，方可按照法律法规有关规定办理转让手续；转让方与受让方应当签订转让协议，并报市供热行政主管部门备案。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff80818189b5c330018a1b16b6fe7375 := remaining .day 20
theorem rule_ff80818189b5c330018a1b16b6fe7375 (used : Nat) :
    (∃ r : Int, left_ff80818189b5c330018a1b16b6fe7375 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818189b5c330018a1b16b6fe7375 .day 19, left_ff80818189b5c330018a1b16b6fe7375 .day 20, left_ff80818189b5c330018a1b16b6fe7375 .day 21, left_ff80818189b5c330018a1b16b6fe7375 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文
第四十条　燃气用户有权就燃气收费、服务等事项向燃气经营者进行查询，燃气经营者应当自收到查询申请之日起三个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向全省统一综合服务平台进行投诉，有关部门应当自收到投诉之日起十个工作日内予以处理。
期限余量 · 「自收到投诉之日起十个工作日内」
-/
def left_ff8081819c46f9bb019cd15eab97510f := remaining .workday 10
theorem rule_ff8081819c46f9bb019cd15eab97510f (used : Nat) :
    (∃ r : Int, left_ff8081819c46f9bb019cd15eab97510f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819c46f9bb019cd15eab97510f .workday 9, left_ff8081819c46f9bb019cd15eab97510f .workday 10, left_ff8081819c46f9bb019cd15eab97510f .workday 11, left_ff8081819c46f9bb019cd15eab97510f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文
第十九条　建设项目附属绿化工程应当纳入建设工程竣工验收范围。
建设单位应当自验收合格之日起十五个工作日内将附属绿化工程的竣工验收资料报送城镇绿化行政主管部门备案。有关资料应当纳入城镇建设档案进行管理。
期限余量 · 「自验收合格之日起十五个工作日内」
-/
def left_ff8080816eb1afb8016ec0cd566111e1 := remaining .workday 15
theorem rule_ff8080816eb1afb8016ec0cd566111e1 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0cd566111e1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8080816eb1afb8016ec0cd566111e1 .workday 14, left_ff8080816eb1afb8016ec0cd566111e1 .workday 15, left_ff8080816eb1afb8016ec0cd566111e1 .workday 16, left_ff8080816eb1afb8016ec0cd566111e1 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文
第三十条　违反本条例，在大伙房水库输水工程管理和保护范围内有下列行为的，由省水行政主管部门责令停止违法行为，恢复原状或者采取补救措施；逾期不恢复或者不采取补救措施的，由省水行政主管部门依法组织代为恢复或者采取补救措施，所需费用由违法单位或者个人负担，并按照下列规定处以罚款：
（一）移动、涂改或者破坏输水工程界桩、界碑的，处500元以上2000元以下罚款；
（二）种植深根植物的，处500元以上2000元以下罚款；
（三）在输水工程输变电线路上私自架线、接线的，处1万元以上2万元以下罚款；
（四）采石、取土、取水、挖砂、挖塘、堆放大宗物料或者垃圾(废渣)的，处1万元以上2万元以下罚款；
（五）侵占、拆除、损毁或者擅自操作输水工程设施的，处2万元以上3万元以下罚款；
（六）擅自在大伙房水库输水工程管理范围以及输水隧洞、地下输水管道保护范围内埋设供水、供电、供气和光缆等地下管线以及新建、扩建、改建道路、桥梁等工程设施的，处1万元以上5万元以下罚款；
（七）爆破、钻探、采矿、打井或者从事危及管道设施安全水下作业的，处3万元以上5万元以下罚款；
（八）擅自在苏子河河段管理和保护范围内新建、扩建、改建水工程，处1万元以上5万元以下罚款，情节严重的，处5万元以上10万元以下罚款。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def fine_4028abcc61277793016127fafed03be3 := inBand 2000000 3000000
theorem rule_4028abcc61277793016127fafed03be3 (fen : Nat) :
    fine_4028abcc61277793016127fafed03be3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127fafed03be3 1999999, fine_4028abcc61277793016127fafed03be3 2000000, fine_4028abcc61277793016127fafed03be3 3000000, fine_4028abcc61277793016127fafed03be3 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文
第五十一条　数据处理市场主体违反本条例规定，侵害其他市场主体合法权益的，由市场监督管理部门或者相关行业主管部门按照职责责令改正，没收违法所得；拒不改正的，处五万元以上五十万元以下罚款；情节严重的，处上一年度营业额百分之五以下罚款，最高不超过五千万元。法律、行政法规另有规定的，从其规定。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff80818181951e170181a44d81153f95 := inBand 5000000 50000000
theorem rule_ff80818181951e170181a44d81153f95 (fen : Nat) :
    fine_ff80818181951e170181a44d81153f95 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818181951e170181a44d81153f95 4999999, fine_ff80818181951e170181a44d81153f95 5000000, fine_ff80818181951e170181a44d81153f95 50000000, fine_ff80818181951e170181a44d81153f95 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文
第十六条　用人单位应当从失业人员失业之日起3日内为失业人员出具终止或者解除劳动关系的证明，告知其按照规定享受失业保险待遇的权利，并将失业人员的名单自终止或者解除劳动关系之日起7日内报失业人员户口所在地失业保险经办机构备案。
职工失业后，应当持本单位为其出具的终止或者解除劳动关系的证明，从终止或者解除劳动关系之日起30日内到失业人员户口所在地失业保险经办机构办理失业登记。失业保险金自办理失业登记之日起计算。
失业保险金应当按月发放。失业人员凭失业保险经办机构为其开具领取失业保险金的单证，到指定银行领取失业保险金。
期限余量 · 「自终止或者解除劳动关系之日起7日内」
-/
def left_4028abcc61277793016128641e392311 := remaining .day 7
theorem rule_4028abcc61277793016128641e392311 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128641e392311 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016128641e392311 .day 6, left_4028abcc61277793016128641e392311 .day 7, left_4028abcc61277793016128641e392311 .day 8, left_4028abcc61277793016128641e392311 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文
第九条　县级见义勇为工作主管部门牵头组建由有关单位参加的评审委员会，自接到申报之日起二十个工作日内，完成调查、核实工作。情况特殊的，可以延长至六十个工作日。
对于无申报人的见义勇为行为，县级见义勇为工作主管部门可以自行组织开展调查、核实工作。
见义勇为工作主管部门调查核实时，有关单位和个人应当予以配合。
期限余量 · 「自接到申报之日起二十个工作日内」
-/
def left_ff8081819aedd494019b347577f47b7f := remaining .workday 20
theorem rule_ff8081819aedd494019b347577f47b7f (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b347577f47b7f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819aedd494019b347577f47b7f .workday 19, left_ff8081819aedd494019b347577f47b7f .workday 20, left_ff8081819aedd494019b347577f47b7f .workday 21, left_ff8081819aedd494019b347577f47b7f .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文
第十三条　凡在营业场所内发生卖淫、嫖娼、赌博和色情陪侍等违法犯罪行为的，依照下列规定处理：
（一）对卖淫、嫖娼、赌博等违法犯罪行为，依照有关法律、法规处罚；
（二）对提供和接受色情陪侍的行为人，处1000元以上3000元以下罚款；
（三）对发生色情陪侍活动的营业场所，按照《娱乐场所管理条例》的规定处罚。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def fine_ff80818189b5beeb018a1b15043b64e3 := inBand 100000 300000
theorem rule_ff80818189b5beeb018a1b15043b64e3 (fen : Nat) :
    fine_ff80818189b5beeb018a1b15043b64e3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff80818189b5beeb018a1b15043b64e3 99999, fine_ff80818189b5beeb018a1b15043b64e3 100000, fine_ff80818189b5beeb018a1b15043b64e3 300000, fine_ff80818189b5beeb018a1b15043b64e3 300001) =
    (false, true, true, false) := by decide

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文
第三十六条　对学生人身损害赔偿的处理，当事人可以协商解决。双方自愿，可以书面请求学校主管部门进行调解。也可以依法向人民法院提起诉讼。学校主管部门主持调解的，应当在收到书面调解申请书之日起30日内完成。
期限余量 · 「30日内」
-/
def left_4028abcc61277793016127ee237a2dee := remaining .day 30
theorem rule_4028abcc61277793016127ee237a2dee (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ee237a2dee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ee237a2dee .day 29, left_4028abcc61277793016127ee237a2dee .day 30, left_4028abcc61277793016127ee237a2dee .day 31, left_4028abcc61277793016127ee237a2dee .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文
第六十一条　生产经营单位违反本条例规定有下列行为之一的，给予警告，并可处二万元以上五万元以下的罚款：
（一）未建立安全生产规章制度或者不执行安全生产规章制度的；
（二）违章指挥或者强令从业人员违章、冒险作业的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff808181971b83ab0197969709c85938 := inBand 2000000 5000000
theorem rule_ff808181971b83ab0197969709c85938 (fen : Nat) :
    fine_ff808181971b83ab0197969709c85938 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181971b83ab0197969709c85938 1999999, fine_ff808181971b83ab0197969709c85938 2000000, fine_ff808181971b83ab0197969709c85938 5000000, fine_ff808181971b83ab0197969709c85938 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文
第十五条　宗教活动场所经批准筹备并建设完工后，应当向所在地县宗教事务部门申请登记。县宗教事务部门应当自收到申请之日起三十日内对该宗教活动场所的管理组织、规章制度建设等情况进行审核，对符合条件的予以登记，发给《宗教活动场所登记证》。
宗教活动场所符合法人条件的，经所在地宗教团体同意，并报县宗教事务部门审查同意后，可以到民政部门办理法人登记。民政部门准予登记的，发给《宗教活动场所法人登记证书》。
宗教活动场所不得以教会、教派、人名等冠名。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8081818c00e12e018c1fe96b7364be := remaining .day 30
theorem rule_ff8081818c00e12e018c1fe96b7364be (used : Nat) :
    (∃ r : Int, left_ff8081818c00e12e018c1fe96b7364be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c00e12e018c1fe96b7364be .day 29, left_ff8081818c00e12e018c1fe96b7364be .day 30, left_ff8081818c00e12e018c1fe96b7364be .day 31, left_ff8081818c00e12e018c1fe96b7364be .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文
第二十一条　城市新建民用建筑，违反国家和省有关规定不修建防空地下室的，由县以上人民政府人民防空主管部门责令限期易地补建或缴纳易地建设费，并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_4028abcc61277793016127fffe534141 := inBand 1000000 10000000
theorem rule_4028abcc61277793016127fffe534141 (fen : Nat) :
    fine_4028abcc61277793016127fffe534141 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127fffe534141 999999, fine_4028abcc61277793016127fffe534141 1000000, fine_4028abcc61277793016127fffe534141 10000000, fine_4028abcc61277793016127fffe534141 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文
第二十条　代表根据统一安排进行视察时，可以约见本级或者下级有关国家机关负责人，由县级以上的地方各级人民代表大会常务委员会办事机构、工作机构或者乡、民族乡、镇的人民代表大会主席、副主席负责联系安排，并在七日内，将联系安排情况告知代表本人。被约见的有关国家机关负责人或者由其委托的负责人员应当认真听取代表的建议、批评和意见，并在三十日内将办理情况书面答复代表本人，同时将有关情况书面报告同级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团。
期限余量 · 「七日内」
-/
def left_ff8081819ff54ab801a094799925093f := remaining .day 7
theorem rule_ff8081819ff54ab801a094799925093f (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a094799925093f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819ff54ab801a094799925093f .day 6, left_ff8081819ff54ab801a094799925093f .day 7, left_ff8081819ff54ab801a094799925093f .day 8, left_ff8081819ff54ab801a094799925093f .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文
第十二条　发包方将以其他方式承包的农村土地发包给本集体经济组织以外的单位或者个人承包的，应当事先经本集体经济组织成员的村民会议2/3以上成员或者2/3以上村民代表同意，并报乡（镇）人民政府批准。乡（镇）人民政府应当自收到申请之日起20日内作出是否批准的决定。
期限余量 · 「自收到申请之日起20日内」
-/
def left_ff80808176d5cbce0176d659470000e3 := remaining .day 20
theorem rule_ff80808176d5cbce0176d659470000e3 (used : Nat) :
    (∃ r : Int, left_ff80808176d5cbce0176d659470000e3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80808176d5cbce0176d659470000e3 .day 19, left_ff80808176d5cbce0176d659470000e3 .day 20, left_ff80808176d5cbce0176d659470000e3 .day 21, left_ff80808176d5cbce0176d659470000e3 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文
第十八条　常务委员会听取和审议专项工作报告后，有关专门委员会或者常务委员会有关工作机构应当及时整理常务委员会组成人员的审议意见。审议意见可以由常务委员会主任、副主任或者秘书长审定，重要的审议意见也可以由主任会议决定。
审议意见在常务委员会会议闭会后的五个工作日内，由常务委员会有关办事机构交由本级人民政府、监察委员会、人民法院或者人民检察院研究处理。人民政府、监察委员会、人民法院或者人民检察院一般应当在两个月内，将研究处理情况由其办事机构送交有关专门委员会或者常务委员会有关工作机构征求意见后，书面报告常务委员会。
期限余量 · 「五个工作日内」
-/
def left_ff808181971b86bf0197968d33952f44 := remaining .workday 5
theorem rule_ff808181971b86bf0197968d33952f44 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf0197968d33952f44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181971b86bf0197968d33952f44 .workday 4, left_ff808181971b86bf0197968d33952f44 .workday 5, left_ff808181971b86bf0197968d33952f44 .workday 6, left_ff808181971b86bf0197968d33952f44 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文
第十六条　拟征收农民集体所有土地的，市、县（区）人民政府应当依法履行征地程序。
有关部门应当与拟征收土地的所有权人、使用权人签订征地补偿安置协议。申请征收土地的市、县（区）人民政府应当及时落实土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等的补偿费用、社会保障费用等，并保证足额到位，专款专用。有关费用未足额到位的，不得批准征收土地。
征收土地申请经依法批准后，应当在土地征收公告期满之日起十五个工作日内，足额支付征地补偿费用。
期限余量 · 「十五个工作日内」
-/
def left_ff8081817e00906b017e0991362e2058 := remaining .workday 15
theorem rule_ff8081817e00906b017e0991362e2058 (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e0991362e2058 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817e00906b017e0991362e2058 .workday 14, left_ff8081817e00906b017e0991362e2058 .workday 15, left_ff8081817e00906b017e0991362e2058 .workday 16, left_ff8081817e00906b017e0991362e2058 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第二十九条　在城市、镇规划区内的建设项目，建设单位应当依法申请领取建设用地规划许可证。
受理申请的城乡规划主管部门应当依法审核。对符合要求的，应当自受理申请之日起20日内核发建设用地规划许可证；对不符合要求的，不予核发，告知申请人并书面说明理由。
期限余量 · 「自受理申请之日起20日内」
-/
def left_4028abcc61277793016127fe2d133f4b := remaining .day 20
theorem rule_4028abcc61277793016127fe2d133f4b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fe2d133f4b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127fe2d133f4b .day 19, left_4028abcc61277793016127fe2d133f4b .day 20, left_4028abcc61277793016127fe2d133f4b .day 21, left_4028abcc61277793016127fe2d133f4b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文
第十三条　工会主席、副主席任期未满时，不得随意调动其工作。确因工作需要调动时，在作出决定前，应当以书面形式征得本级工会委员会和上一级工会的同意。本级工会委员会和上一级工会，应当在接到通知之日起15日内以书面形式作出答复。
期限余量 · 「15日内」
-/
def left_ff80818189b5c330018a1b1376ce734f := remaining .day 15
theorem rule_ff80818189b5c330018a1b1376ce734f (used : Nat) :
    (∃ r : Int, left_ff80818189b5c330018a1b1376ce734f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818189b5c330018a1b1376ce734f .day 14, left_ff80818189b5c330018a1b1376ce734f .day 15, left_ff80818189b5c330018a1b1376ce734f .day 16, left_ff80818189b5c330018a1b1376ce734f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文
第二十六条　归侨、侨眷对侵犯其合法权益的行为，有权向有关部门提出控告，受理部门应当在法定期限内（未规定期限的应当在30日内）做出答复；也可以依法向人民法院提起诉讼。归国华侨联合会应当给予支持和帮助。
期限余量 · 「30日内」
-/
def left_4028abcc612777930161286462152352 := remaining .day 30
theorem rule_4028abcc612777930161286462152352 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286462152352 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161286462152352 .day 29, left_4028abcc612777930161286462152352 .day 30, left_4028abcc612777930161286462152352 .day 31, left_4028abcc612777930161286462152352 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文
第三十二条　对侵害未成年人合法权益的行为，未成年人保护工作机构有权要求有关部门及时依法查处；对严重侵害未成年人的行为或者造成严重社会影响的侵害未成年人权益的事件，未成年人保护工作机构可以向有关部门发出督办意见书。有关部门应当在接到督办意见书后15个工作日内依法处理并作出书面答复；逾期不作出答复也不处理的，未成年人保护工作机构可以建议同级人民政府或者上级组织责令其改正，并可以建议追究直接责任人的责任。
期限余量 · 「15个工作日内」
-/
def left_4028abcc61277793016128097b3d4b58 := remaining .workday 15
theorem rule_4028abcc61277793016128097b3d4b58 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128097b3d4b58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016128097b3d4b58 .workday 14, left_4028abcc61277793016128097b3d4b58 .workday 15, left_4028abcc61277793016128097b3d4b58 .workday 16, left_4028abcc61277793016128097b3d4b58 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文
第三条　省、市国家机关的决议、决定、命令和指示，如有不适合自治县实际情况的，自治县的自治机关可以报经该国家机关批准，变通执行或者停止执行；该国家机关应当在收到报告之日起60日内给予答复。
期限余量 · 「60日内」
-/
def left_4028abcc6127779301612807eb3249ce := remaining .day 60
theorem rule_4028abcc6127779301612807eb3249ce (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612807eb3249ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612807eb3249ce .day 59, left_4028abcc6127779301612807eb3249ce .day 60, left_4028abcc6127779301612807eb3249ce .day 61, left_4028abcc6127779301612807eb3249ce .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文
第三十三条　未办理取水许可证，擅自直接从江河、湖泊和地下取水的，由县以上人民政府水行政主管部门依据职权，责令停止违法行为，限期采取补救措施，处2万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_ff8081818c1e1cb0018c1ff485120d87 := inBand 2000000 10000000
theorem rule_ff8081818c1e1cb0018c1ff485120d87 (fen : Nat) :
    fine_ff8081818c1e1cb0018c1ff485120d87 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818c1e1cb0018c1ff485120d87 1999999, fine_ff8081818c1e1cb0018c1ff485120d87 2000000, fine_ff8081818c1e1cb0018c1ff485120d87 10000000, fine_ff8081818c1e1cb0018c1ff485120d87 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文
第四十条　违反本办法第十条第二款规定，围海造地、开发滩涂或者从事其他活动的，责令停止违法行为，恢复原状或者采取其他补救措施，可以处1000元以上50000元以下罚款，既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「1000元以上50000元以下罚款」
-/
def fine_ff80808171e9e18101723a6467775954 := inBand 100000 5000000
theorem rule_ff80808171e9e18101723a6467775954 (fen : Nat) :
    fine_ff80808171e9e18101723a6467775954 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 4900000 :=
  offset_iff 100000 5000000 fen (by decide)
example : (fine_ff80808171e9e18101723a6467775954 99999, fine_ff80808171e9e18101723a6467775954 100000, fine_ff80808171e9e18101723a6467775954 5000000, fine_ff80808171e9e18101723a6467775954 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第十七条　出租汽车退出运营服务时，应当自退出之日起三日内清除车身营运标志，拆除营运设施，向道路运输管理机构交回相关营运证件及标志。
禁止在非出租汽车上设置出租汽车顶灯、待租、计程计价设备等营运设施、标志。
期限余量 · 「自退出之日起三日内」
-/
def left_4028abcc6127779301612817a3c75839 := remaining .day 3
theorem rule_4028abcc6127779301612817a3c75839 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817a3c75839 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612817a3c75839 .day 2, left_4028abcc6127779301612817a3c75839 .day 3, left_4028abcc6127779301612817a3c75839 .day 4, left_4028abcc6127779301612817a3c75839 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文
第三十三条　中介组织及其从业人员违反本条例第十七条规定，法律、法规中已有处罚规定的，依照其规定执行；没有处罚规定的，由相关行政管理部门责令限期改正，并处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_4028abcc61277793016127fe62723f86 := inBand 100000 500000
theorem rule_4028abcc61277793016127fe62723f86 (fen : Nat) :
    fine_4028abcc61277793016127fe62723f86 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127fe62723f86 99999, fine_4028abcc61277793016127fe62723f86 100000, fine_4028abcc61277793016127fe62723f86 500000, fine_4028abcc61277793016127fe62723f86 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第二十五条　排水设施管理单位对堵塞的排水设施应及时疏通，特殊情况需移动排水设施排出积水时，应在排水处设置明显警示标志或者采取监护措施；对丢失、损坏的排水设施，必须在发现后3日内进行安装或者维修。
期限余量 · 「3日内」
-/
def left_4028abcc612777930161288c126942af := remaining .day 3
theorem rule_4028abcc612777930161288c126942af (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288c126942af .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161288c126942af .day 2, left_4028abcc612777930161288c126942af .day 3, left_4028abcc612777930161288c126942af .day 4, left_4028abcc612777930161288c126942af .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文
第七条　省、市、县人民政府应当建立完善信用信息共享平台，实现严重失信信息共享。除法律法规另有规定外，严重失信行为认定机构应当在严重失信行为认定后七个工作日内，将严重失信行为主体信息上传至信用信息共享平台。
省、市、县人民政府信用体系建设主管部门应当按照法律、法规和国家有关规定，将严重失信行为认定机构报送的严重失信行为主体名单纳入联合惩戒对象名单。
期限余量 · 「七个工作日内」
-/
def left_ff8081817b149d62017b2e00eb5c2c2c := remaining .workday 7
theorem rule_ff8081817b149d62017b2e00eb5c2c2c (used : Nat) :
    (∃ r : Int, left_ff8081817b149d62017b2e00eb5c2c2c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817b149d62017b2e00eb5c2c2c .workday 6, left_ff8081817b149d62017b2e00eb5c2c2c .workday 7, left_ff8081817b149d62017b2e00eb5c2c2c .workday 8, left_ff8081817b149d62017b2e00eb5c2c2c .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文
第十七条　技术合同变更或者解除时，原申请认定登记方应当自变更、解除之日起30日内，到原认定登记的科学技术行政部门办理变更或者注销手续。
期限余量 · 「自变更、解除之日起30日内」
-/
def left_4028abcc6127779301612869a9bb283f := remaining .day 30
theorem rule_4028abcc6127779301612869a9bb283f (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612869a9bb283f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612869a9bb283f .day 29, left_4028abcc6127779301612869a9bb283f .day 30, left_4028abcc6127779301612869a9bb283f .day 31, left_4028abcc6127779301612869a9bb283f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文
第九条　文化和旅游行政部门应当按照法律、法规规定的条件审批文化市场经营项目，并在受理申请之日起20日内作出行政许可决定。法律、法规对于办结期限另有规定的，按照规定办理。
期限余量 · 「20日内」
-/
def left_ff808181971b8973019796951dec4d19 := remaining .day 20
theorem rule_ff808181971b8973019796951dec4d19 (used : Nat) :
    (∃ r : Int, left_ff808181971b8973019796951dec4d19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181971b8973019796951dec4d19 .day 19, left_ff808181971b8973019796951dec4d19 .day 20, left_ff808181971b8973019796951dec4d19 .day 21, left_ff808181971b8973019796951dec4d19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文
第四十三条　省、市、县人民政府应当指定或者设立统一的旅游投诉受理机构。
受理机构应当自受理之日起三十日内作出处理决定，并书面告知投诉者；属于其他部门职责范围的投诉，受理机构应当在三个工作日内移交有关部门处理并告知投诉者；受移送部门应当自收到移送通知之日起三十日内作出处理决定，并书面告知投诉者；涉及多个部门的投诉，由旅游主管部门或者本级人民政府统一协调有关部门调查处理，有关部门自受理之日起六十日内作出处理决定，并书面告知投诉者。
法律、法规及有关规定对投诉处理时限少于前款规定的，依照其规定。
对事实清楚的投诉，受理机构或者受移送部门应当立即制止、纠正被投诉人及其从业人员的损害行为。
期限余量 · 「自受理之日起三十日内」
-/
def left_ff8080816eea6bee016efea803ae5935 := remaining .day 30
theorem rule_ff8080816eea6bee016efea803ae5935 (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016efea803ae5935 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eea6bee016efea803ae5935 .day 29, left_ff8080816eea6bee016efea803ae5935 .day 30, left_ff8080816eea6bee016efea803ae5935 .day 31, left_ff8080816eea6bee016efea803ae5935 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文
第十五条　单位存在治安隐患的，公安机关应当责令限期整改，并处警告；单位逾期不整改，造成公民人身伤害、公私财产损失，或者严重威胁公民人身安全、公私财产安全或者公共安全的，对单位处1万元以上10万元以下罚款，对单位主要负责人和其他直接责任人员处500元以上5000元以下的罚款，并可以建议有关组织对单位主要负责人和其他直接责任人员依法给予处分；情节严重，构成犯罪的，依法追究刑事责任。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_4028abcc61277793016128612cb2204b := inBand 1000000 10000000
theorem rule_4028abcc61277793016128612cb2204b (fen : Nat) :
    fine_4028abcc61277793016128612cb2204b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128612cb2204b 999999, fine_4028abcc61277793016128612cb2204b 1000000, fine_4028abcc61277793016128612cb2204b 10000000, fine_4028abcc61277793016128612cb2204b 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文
第十九条　机动车排放检验机构及其负责人对检验数据的真实性和准确性负责。
机动车所有人或者使用人对机动车排放检验机构的检验结果有异议的，可以在接到检验结果通知书之日起五个工作日内，向所在地市、县生态环境主管部门申请复检；市、县生态环境主管部门应当自接到复检申请之日起七个工作日内组织复检。
生态环境主管部门可以通过现场检查排放检验过程、审查原始检验记录或者报告等资料、审核年度工作报告、组织检验能力比对实验、检测过程及数据联网监控等方式，加强对检验机构的监督管理。
期限余量 · 「自接到复检申请之日起七个工作日内」
-/
def left_ff80808171e9e1810171ee0acc98082a := remaining .workday 7
theorem rule_ff80808171e9e1810171ee0acc98082a (used : Nat) :
    (∃ r : Int, left_ff80808171e9e1810171ee0acc98082a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808171e9e1810171ee0acc98082a .workday 6, left_ff80808171e9e1810171ee0acc98082a .workday 7, left_ff80808171e9e1810171ee0acc98082a .workday 8, left_ff80808171e9e1810171ee0acc98082a .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文
第十五条　选民名单应当在选举日的二十日前由村民选举委员会公布。村民对公布的选民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081817e9b2546017f0046b5566bf7 := remaining .day 5
theorem rule_ff8081817e9b2546017f0046b5566bf7 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b2546017f0046b5566bf7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817e9b2546017f0046b5566bf7 .day 4, left_ff8081817e9b2546017f0046b5566bf7 .day 5, left_ff8081817e9b2546017f0046b5566bf7 .day 6, left_ff8081817e9b2546017f0046b5566bf7 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文
第四十七条　违反本条例规定，实施疫木采伐的单位或者个人造成疫木流失的，由林业主管部门处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081818225814401825da2ad1c2d56 := inBand 500000 5000000
theorem rule_ff8081818225814401825da2ad1c2d56 (fen : Nat) :
    fine_ff8081818225814401825da2ad1c2d56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818225814401825da2ad1c2d56 499999, fine_ff8081818225814401825da2ad1c2d56 500000, fine_ff8081818225814401825da2ad1c2d56 5000000, fine_ff8081818225814401825da2ad1c2d56 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文
第十一条　禁止采集、采伐国家重点保护的天然林木种质资源。因科研等特殊情况需要采集、采伐的，应当向省林业行政主管部门提出申请，并提交科研管理部门批准的科研计划和实施方案。
省林业行政主管部门应当自收到申请之日起7个工作日内作出批准或者不予批准的决定；不予批准的，应当书面说明理由。采集、采伐珍稀、濒危树种的，省林业行政主管部门应当自收到申请之日起5个工作日内报国务院林业行政主管部门审批。
期限余量 · 「自收到申请之日起5个工作日内」
-/
def left_ff8080817208270701723a56c2571874 := remaining .workday 5
theorem rule_ff8080817208270701723a56c2571874 (used : Nat) :
    (∃ r : Int, left_ff8080817208270701723a56c2571874 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080817208270701723a56c2571874 .workday 4, left_ff8080817208270701723a56c2571874 .workday 5, left_ff8080817208270701723a56c2571874 .workday 6, left_ff8080817208270701723a56c2571874 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文
第十一条　民办学校应当在取得办学许可证后30日内到民政部门办理法人登记。民政部门应当简化登记手续，对提供符合《中华人民共和国民办教育促进法实施条例》规定材料的民办学校，应当自收到申请材料之日起5个工作日内完成登记程序。
期限余量 · 「自收到申请材料之日起5个工作日内」
-/
def left_4028abcc612777930161285443b413c7 := remaining .workday 5
theorem rule_4028abcc612777930161285443b413c7 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285443b413c7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161285443b413c7 .workday 4, left_4028abcc612777930161285443b413c7 .workday 5, left_4028abcc612777930161285443b413c7 .workday 6, left_4028abcc612777930161285443b413c7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文
第三十二条　违反本条例规定，广播、电视、报纸、电信、网络等媒体未按照要求播发或者刊登灾害性天气预报、气象灾害预警信号的，由气象主管机构责令改正，给予警告；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5ba681ce0d40168829fb94c170a := inBand 1000000 5000000
theorem rule_2c90e5ba681ce0d40168829fb94c170a (fen : Nat) :
    fine_2c90e5ba681ce0d40168829fb94c170a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5ba681ce0d40168829fb94c170a 999999, fine_2c90e5ba681ce0d40168829fb94c170a 1000000, fine_2c90e5ba681ce0d40168829fb94c170a 5000000, fine_2c90e5ba681ce0d40168829fb94c170a 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文
第二十条　进出口水产苗种的单位和个人应当向省渔业行政主管部门提出申请。省
渔业行政主管部门应当自受理之日起15日内对进出口水产苗种的申报材料进行审查核实，按照审批权限直接审批或者初步审查后报国家渔业行政主管部门审批。
期限余量 · 「自受理之日起15日内」
-/
def left_4028abcc6127779301612853c711135b := remaining .day 15
theorem rule_4028abcc6127779301612853c711135b (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612853c711135b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612853c711135b .day 14, left_4028abcc6127779301612853c711135b .day 15, left_4028abcc6127779301612853c711135b .day 16, left_4028abcc6127779301612853c711135b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文
第三十八条　违反本条例规定，水利工程未经验收或者验收不合格，进行后续施工或者擅自投入运行使用的，由水行政主管部门责令改正，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817b149d62017b29a2f3411ca8 := inBand 1000000 10000000
theorem rule_ff8081817b149d62017b29a2f3411ca8 (fen : Nat) :
    fine_ff8081817b149d62017b29a2f3411ca8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817b149d62017b29a2f3411ca8 999999, fine_ff8081817b149d62017b29a2f3411ca8 1000000, fine_ff8081817b149d62017b29a2f3411ca8 10000000, fine_ff8081817b149d62017b29a2f3411ca8 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文
第二十七条　违反本条例规定，侵占、毁坏水文监测设施或者未经批准擅自移动、使用水文监测设施的，由水行政主管部门依照管理权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处一万元以上五万元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808171e9e181017202c599ac32bf := inBand 1000000 5000000
theorem rule_ff80808171e9e181017202c599ac32bf (fen : Nat) :
    fine_ff80808171e9e181017202c599ac32bf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808171e9e181017202c599ac32bf 999999, fine_ff80808171e9e181017202c599ac32bf 1000000, fine_ff80808171e9e181017202c599ac32bf 5000000, fine_ff80808171e9e181017202c599ac32bf 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文
第四十八条　违反本条例规定，在划定的禁养、限养区域内从事畜禽养殖活动的，由生态环境主管部门责令限期改正；逾期未改正的，可以处一千元以上五千元以下的罚款，报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff80818180e0a61301811401fbbc0e21 := inBand 100000 500000
theorem rule_ff80818180e0a61301811401fbbc0e21 (fen : Nat) :
    fine_ff80818180e0a61301811401fbbc0e21 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818180e0a61301811401fbbc0e21 99999, fine_ff80818180e0a61301811401fbbc0e21 100000, fine_ff80818180e0a61301811401fbbc0e21 500000, fine_ff80818180e0a61301811401fbbc0e21 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文
第三十六条　违反本条例规定，未办理河道采砂许可证从事河道采砂活动的，由水行政主管部门责令改正；拒不改正的，没收直接用于违法开采的工具、设备以及违法采出的砂石，处违法采出的砂石市场价值一倍以上三倍以下罚款，没有采出砂石或者违法采出的砂石市场价值不足十万元的，处十万元以上五十万元以下罚款，并可以责令停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081819951e0520199521ba0a40156 := inBand 10000000 50000000
theorem rule_ff8081819951e0520199521ba0a40156 (fen : Nat) :
    fine_ff8081819951e0520199521ba0a40156 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819951e0520199521ba0a40156 9999999, fine_ff8081819951e0520199521ba0a40156 10000000, fine_ff8081819951e0520199521ba0a40156 50000000, fine_ff8081819951e0520199521ba0a40156 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文
第二十一条　法律援助机构应当按照下列规定时限指派法律援助人员：
（一）民事、行政法律援助事项，应当自作出给予法律援助决定之日起七个工作日内指派；
（二）刑事法律援助事项，应当自作出给予法律援助决定之日起三日内指派；
（三）公安机关、人民检察院、人民法院依法通知法律援助机构提供法律援助的案件，法律援助机构应当自收到通知辩护、代理公函之日起三日内指派，并函告公安机关、人民检察院、人民法院。
对法定时效即将届满等特殊情况，法律援助机构可以在受理申请的同时指派法律援助人员。
期限余量 · 「自作出给予法律援助决定之日起七个工作日内」
-/
def left_4028abcc6127779301612817a9a35842 := remaining .workday 7
theorem rule_4028abcc6127779301612817a9a35842 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612817a9a35842 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc6127779301612817a9a35842 .workday 6, left_4028abcc6127779301612817a9a35842 .workday 7, left_4028abcc6127779301612817a9a35842 .workday 8, left_4028abcc6127779301612817a9a35842 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文
第二十一条　从事测绘地理信息活动的单位应当依法取得相应等级的测绘资质。
测绘单位名称、注册地址、法定代表人发生变更的，应当在有关部门核准完成变更后三十日内，向测绘资质审查机关申请变更。
乙级及以下测绘资质单位转制或者合并的，其测绘资质条件可以计入转制或者合并后的新单位。新单位应当按照有关规定及时办理变更手续。
期限余量 · 「三十日内」
-/
def left_ff80808175265dd401759720a06a60a1 := remaining .day 30
theorem rule_ff80808175265dd401759720a06a60a1 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401759720a06a60a1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd401759720a06a60a1 .day 29, left_ff80808175265dd401759720a06a60a1 .day 30, left_ff80808175265dd401759720a06a60a1 .day 31, left_ff80808175265dd401759720a06a60a1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文
第三十一条　违反本条例第十八条规定，禁渔期间海洋渔业船舶未按照规定停靠的，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a094cc4510099d := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a094cc4510099d (fen : Nat) :
    fine_ff8081819ff54ab801a094cc4510099d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a094cc4510099d 1999999, fine_ff8081819ff54ab801a094cc4510099d 2000000, fine_ff8081819ff54ab801a094cc4510099d 20000000, fine_ff8081819ff54ab801a094cc4510099d 20000001) =
    (false, true, true, false) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文
第四十四条　消费者协会对消费者权益保护问题进行查询，有关行政管理部门、行业组织和经营者应当自收到查询请求之日起十日内作出答复。逾期不予答复的，消费者协会可以向同级人民政府或者行业监管部门反映，并提出意见和建议。
期限余量 · 「自收到查询请求之日起十日内」
-/
def left_ff80818180e0a44101811403ef750ecf := remaining .day 10
theorem rule_ff80818180e0a44101811403ef750ecf (used : Nat) :
    (∃ r : Int, left_ff80818180e0a44101811403ef750ecf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818180e0a44101811403ef750ecf .day 9, left_ff80818180e0a44101811403ef750ecf .day 10, left_ff80818180e0a44101811403ef750ecf .day 11, left_ff80818180e0a44101811403ef750ecf .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文
第五十二条　消防救援机构在监督检查中发现火灾隐患的，应当通知有关单位或者个人立即采取措施消除隐患；不及时消除隐患可能严重威胁公共安全的，消防救援机构应当依照规定对危险部位或者场所采取临时查封措施。火灾隐患消除后，当事人申请解除查封的，消防救援机构应当自收到申请之日起三个工作日内进行检查，自检查之日起三个工作日内作出是否同意解除临时查封的决定，并送达有关单位或者个人。
期限余量 · 「自收到申请之日起三个工作日内」
-/
def left_ff8081818225814401825da9490e2d96 := remaining .workday 3
theorem rule_ff8081818225814401825da9490e2d96 (used : Nat) :
    (∃ r : Int, left_ff8081818225814401825da9490e2d96 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818225814401825da9490e2d96 .workday 2, left_ff8081818225814401825da9490e2d96 .workday 3, left_ff8081818225814401825da9490e2d96 .workday 4, left_ff8081818225814401825da9490e2d96 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文
第十一条　估价机构应当自接到《估价委托书》之日起7日内作出估价结论（双方另有约定的除外），并制作《估价鉴定结论书》，送达委托人。
《估价鉴定结论书》必须由估价小组成员、估价机构负责人签字或盖章，并加盖估价机构公章。
估价机构对涉案物品作出的估价结论，作为司法机关和行政执法部门处理案件的依据或拍卖参考底价。
期限余量 · 「自接到《估价委托书》之日起7日内」
-/
def left_4028abcc61277793016128690f0f27b4 := remaining .day 7
theorem rule_4028abcc61277793016128690f0f27b4 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128690f0f27b4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016128690f0f27b4 .day 6, left_4028abcc61277793016128690f0f27b4 .day 7, left_4028abcc61277793016128690f0f27b4 .day 8, left_4028abcc61277793016128690f0f27b4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文
第八条　对申请生产经营清真食品的，民族事务行政主管部门应当自受理申请之日起15日内对其生产经营条件进行书面审查、现场核查，对符合生产经营条件的，依法作出准予行政许可的书面决定，并核发《清真食品生产经营许可证》和统一清真标志；不符合生产经营条件的，依法作出不予行政许可的书面决定。
期限余量 · 「自受理申请之日起15日内」
-/
def left_4028abcc6127779301612807ee7e49d2 := remaining .day 15
theorem rule_4028abcc6127779301612807ee7e49d2 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612807ee7e49d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612807ee7e49d2 .day 14, left_4028abcc6127779301612807ee7e49d2 .day 15, left_4028abcc6127779301612807ee7e49d2 .day 16, left_4028abcc6127779301612807ee7e49d2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文
第九条　渔业船舶检验机构应当自收到检验申请之日起3日内实施检验，并按照《渔业船舶法定检验规则》和有关规定的规定时限完成，不得无故拖延。
期限余量 · 「自收到检验申请之日起3日内」
-/
def left_4028abcc6127779301612859368a1898 := remaining .day 3
theorem rule_4028abcc6127779301612859368a1898 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612859368a1898 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612859368a1898 .day 2, left_4028abcc6127779301612859368a1898 .day 3, left_4028abcc6127779301612859368a1898 .day 4, left_4028abcc6127779301612859368a1898 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文
第三十九条　违反本条例规定，建设项目擅自占用省级重要湿地的，由林业草原等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上两千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def fine_ff8081819aedd494019b34c8d8f3022e := inBand 50000 200000
theorem rule_ff8081819aedd494019b34c8d8f3022e (fen : Nat) :
    fine_ff8081819aedd494019b34c8d8f3022e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819aedd494019b34c8d8f3022e 49999, fine_ff8081819aedd494019b34c8d8f3022e 50000, fine_ff8081819aedd494019b34c8d8f3022e 200000, fine_ff8081819aedd494019b34c8d8f3022e 200001) =
    (false, true, true, false) := by decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文
第三十一条　违反本条例第七条第三款规定，违章指挥或者强迫职工违章、冒险作业的，由煤矿安全生产监督管理部门给予警告，并可处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff80818180e0a5d0018113f41abe0dc7 := inBand 2000000 5000000
theorem rule_ff80818180e0a5d0018113f41abe0dc7 (fen : Nat) :
    fine_ff80818180e0a5d0018113f41abe0dc7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff80818180e0a5d0018113f41abe0dc7 1999999, fine_ff80818180e0a5d0018113f41abe0dc7 2000000, fine_ff80818180e0a5d0018113f41abe0dc7 5000000, fine_ff80818180e0a5d0018113f41abe0dc7 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文
第二十二条　有下列行为之一的，由城市人民政府市容环境卫生行政主管部门或者其委托的单位予以处罚：
（一）违反本条例第十三条第二款规定的，对当事人给予警告或者处5元以上50元以下罚款；
（二）违反本条例第十六条规定的，对单位处500元以上5000元以下罚款，并责令立即清理现场，消除危害；
（三）违反本条例第十七条规定的，责令当事人限期处理或者没收擅自饲养的家畜家禽和宠物，并可对个人处100元以上500元以下、对单位处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_4028abcc612777930161288bce5c4269 := inBand 20000 100000
theorem rule_4028abcc612777930161288bce5c4269 (fen : Nat) :
    fine_4028abcc612777930161288bce5c4269 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc612777930161288bce5c4269 19999, fine_4028abcc612777930161288bce5c4269 20000, fine_4028abcc612777930161288bce5c4269 100000, fine_4028abcc612777930161288bce5c4269 100001) =
    (false, true, true, false) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文
第三十五条　业主委员会会议由主任召集和主持，主任因故不能履行职责，可以委托副主任召集。
三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，应当召开业主委员会会议。业主委员会会议每年至少召开一次。
召开业主委员会会议，应当有过半数委员出席。业主委员会作出决定应当经全体委员半数以上同意。
业主委员会的决定应当自决定作出之日起三日内，在物业管理区域内显著位置进行不少于七日的公告。
业主委员会委员不能委托代理人参加会议。
期限余量 · 「自决定作出之日起三日内」
-/
def left_ff808181971b86bf0197969848642f65 := remaining .day 3
theorem rule_ff808181971b86bf0197969848642f65 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf0197969848642f65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181971b86bf0197969848642f65 .day 2, left_ff808181971b86bf0197969848642f65 .day 3, left_ff808181971b86bf0197969848642f65 .day 4, left_ff808181971b86bf0197969848642f65 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文
第三十五条　 违反本条例规定，有下列情形之一的，由卫生计生行政主管部门处三万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）出现生活饮用水污染事件时,未能及时采取处置措施，致使事态发展和扩大的；
（二）瞒报、缓报、谎报生活饮用水污染事件，或者隐匿、毁灭相关证据的；
（三）拒不服从突发水污染事件应急处理指挥、拒不执行停止供水等控制措施的。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016ae988540813cc := inBand 3000000 5000000
theorem rule_2c90e5ba6a291d8f016ae988540813cc (fen : Nat) :
    fine_2c90e5ba6a291d8f016ae988540813cc fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016ae988540813cc 2999999, fine_2c90e5ba6a291d8f016ae988540813cc 3000000, fine_2c90e5ba6a291d8f016ae988540813cc 5000000, fine_2c90e5ba6a291d8f016ae988540813cc 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文
第四十二条　违反本条例第十三条规定，电信业务经营者未执行电信服务标准，并损害用户合法权益的，由电信管理机构发出限期整改书；对逾期不改者，视情节轻重给予警告或者处以五百元以上一万元以下罚款。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def fine_ff808181927f09310193ec70dc4c24aa := inBand 50000 1000000
theorem rule_ff808181927f09310193ec70dc4c24aa (fen : Nat) :
    fine_ff808181927f09310193ec70dc4c24aa fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (fine_ff808181927f09310193ec70dc4c24aa 49999, fine_ff808181927f09310193ec70dc4c24aa 50000, fine_ff808181927f09310193ec70dc4c24aa 1000000, fine_ff808181927f09310193ec70dc4c24aa 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文
第三十条　电力线路保护区内树木所有权人应当保证树木的高度与架空电力线路之间的距离符合安全要求。
电力设施所有权人发现树木等高杆植物与架空电力线路之间的距离不符合安全规定的，应当及时书面通知树木所有权人；树木所有权人应当在接到通知后七日内予以修剪；逾期未修剪的，电力设施所有权人可以修剪，并不补偿相关损失。
期限余量 · 「七日内」
-/
def left_ff8081818c00e12e018c1ff9a92f651e := remaining .day 7
theorem rule_ff8081818c00e12e018c1ff9a92f651e (used : Nat) :
    (∃ r : Int, left_ff8081818c00e12e018c1ff9a92f651e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818c00e12e018c1ff9a92f651e .day 6, left_ff8081818c00e12e018c1ff9a92f651e .day 7, left_ff8081818c00e12e018c1ff9a92f651e .day 8, left_ff8081818c00e12e018c1ff9a92f651e .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文
第四十一条　任何单位和个人有权就涉及电梯安全的事项向全省统一综合服务平台投诉举报，有关部门应当自收到投诉举报之日起十个工作日内予以处理。
期限余量 · 「自收到投诉举报之日起十个工作日内」
-/
def left_ff80808176d5cbce0176d68dc13d027d := remaining .workday 10
theorem rule_ff80808176d5cbce0176d68dc13d027d (used : Nat) :
    (∃ r : Int, left_ff80808176d5cbce0176d68dc13d027d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808176d5cbce0176d68dc13d027d .workday 9, left_ff80808176d5cbce0176d68dc13d027d .workday 10, left_ff80808176d5cbce0176d68dc13d027d .workday 11, left_ff80808176d5cbce0176d68dc13d027d .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文
第三十九条　违反本条例第二十五条规定，运输畜禽产品不符合规定条件的，由畜牧兽医行政主管部门或者食品药品监督管理部门按照各自职责分工，责令改正，给予警告；拒不改正的，责令停产停业，并处两千元以上五万元以下的罚款；情节严重的，由原发证部门吊销许可证。
罚款区间 · 「两千元以上五万元以下的罚款」
-/
def fine_ff8080817217c6df01723aeed88112d6 := inBand 200000 5000000
theorem rule_ff8080817217c6df01723aeed88112d6 (fen : Nat) :
    fine_ff8080817217c6df01723aeed88112d6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (fine_ff8080817217c6df01723aeed88112d6 199999, fine_ff8080817217c6df01723aeed88112d6 200000, fine_ff8080817217c6df01723aeed88112d6 5000000, fine_ff8080817217c6df01723aeed88112d6 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文
第二十四条　违反本条例第十条第二款规定，未经县级以上人民政府生态环境主管部门同意夜间开工作业的，由所在地县级以上人民政府生态环境主管部门依照管理权限责令改正，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816fbc57c101710653cdae762a := inBand 1000000 5000000
theorem rule_ff8080816fbc57c101710653cdae762a (fen : Nat) :
    fine_ff8080816fbc57c101710653cdae762a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816fbc57c101710653cdae762a 999999, fine_ff8080816fbc57c101710653cdae762a 1000000, fine_ff8080816fbc57c101710653cdae762a 5000000, fine_ff8080816fbc57c101710653cdae762a 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文
第四十五条　采矿权人不按照规定闭坑，由县以上自然资源主管部门按照其矿山规模和开采方式及对地质、生态、环境的影响程度处3万元以上10万元以下的罚款；对造成经济损失和人身伤害的，应赔偿直接经济损失；情节严重的，依法追究直接责任人员的刑事责任。
罚款区间 · 「3万元以上10万元以下的罚款」
-/
def fine_ff8081818e750bc6018f1511229e1ce9 := inBand 3000000 10000000
theorem rule_ff8081818e750bc6018f1511229e1ce9 (fen : Nat) :
    fine_ff8081818e750bc6018f1511229e1ce9 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081818e750bc6018f1511229e1ce9 2999999, fine_ff8081818e750bc6018f1511229e1ce9 3000000, fine_ff8081818e750bc6018f1511229e1ce9 10000000, fine_ff8081818e750bc6018f1511229e1ce9 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文
第三十六条　矿山企业未采取措施消除事故隐患的，责令立即消除或者限期消除；矿山企业拒不执行的，责令停产停业整顿，并处十万元以上五十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8080816f65c379016f832b01882f7b := inBand 2000000 5000000
theorem rule_ff8080816f65c379016f832b01882f7b (fen : Nat) :
    fine_ff8080816f65c379016f832b01882f7b fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8080816f65c379016f832b01882f7b 1999999, fine_ff8080816f65c379016f832b01882f7b 2000000, fine_ff8080816f65c379016f832b01882f7b 5000000, fine_ff8080816f65c379016f832b01882f7b 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文
第三十七条　公共信用信息工作机构收到异议申请后，应当在三个工作日内进行核查。因公共信用信息工作机构原因造成错误的，应当立即更正，并将更正结果在二个工作日内告知申请人；对非因公共信用信息工作机构原因造成的异议信息，应当通知有关部门和单位核查，有关部门和单位应当自收到核查通知之日起五个工作日内回复，公共信用信息工作机构应当在收到核查回复后二个工作日内将核查结果书面告知申请人；申请人仍有异议的，由公共信用信息工作机构移交有关部门和单位处理。
信用主体提出异议的，公共信用信息工作机构应当作出异议标注。对无法核实真实性的异议信息，应当及时予以删除并记录删除原因。异议处理需要检验、检测、检疫、鉴定或者专家评审的，所需时间不计入异议申请办理时间。
期限余量 · 「自收到核查通知之日起五个工作日内」
-/
def left_ff8081817e00906b017e0981fcf02039 := remaining .workday 5
theorem rule_ff8081817e00906b017e0981fcf02039 (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e0981fcf02039 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817e00906b017e0981fcf02039 .workday 4, left_ff8081817e00906b017e0981fcf02039 .workday 5, left_ff8081817e00906b017e0981fcf02039 .workday 6, left_ff8081817e00906b017e0981fcf02039 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文
第四十二条　违反本条例规定，邮政、快递等物流经营单位发现寄递、托运疑似毒品或者非法寄递、托运麻醉药品、精神药品、易制毒化学品未按照规定报告的，由公安机关予以警告，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819aedd63e019b34c496217f81 := inBand 1000000 5000000
theorem rule_ff8081819aedd63e019b34c496217f81 (fen : Nat) :
    fine_ff8081819aedd63e019b34c496217f81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819aedd63e019b34c496217f81 999999, fine_ff8081819aedd63e019b34c496217f81 1000000, fine_ff8081819aedd63e019b34c496217f81 5000000, fine_ff8081819aedd63e019b34c496217f81 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文
第十七条　精神卫生医疗机构及其工作人员违反本条例规
定，不使用安全、有效的药物或者未按照病情需求提供相适宜的
设施、设备，导致治疗服务标准降低的，由卫生健康部门责令改正，并处以五千元以上三万元以下的罚款，对有关医务人员，责令暂停六个月以上一年以下执业活动，情节严重的，依法吊销有关医务人员的执业证书；克扣挪用医疗保障基金、社会救助资金的，分别由医疗保障、民政部门责令改正，并处克扣挪用金额二倍以上五倍以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff80818181951e170181a45217cb406d := inBand 500000 3000000
theorem rule_ff80818181951e170181a45217cb406d (fen : Nat) :
    fine_ff80818181951e170181a45217cb406d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff80818181951e170181a45217cb406d 499999, fine_ff80818181951e170181a45217cb406d 500000, fine_ff80818181951e170181a45217cb406d 3000000, fine_ff80818181951e170181a45217cb406d 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文
第四十四条　违反本条例规定，监理单位未按照规定编制绿色建筑专项监理方案，或者未对施工单位按照施工图设计文件和绿色建筑标准进行施工实施监理的，由住房城乡建设主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_2c90e5bb681ce128016882fd155918e3 := inBand 10000000 30000000
theorem rule_2c90e5bb681ce128016882fd155918e3 (fen : Nat) :
    fine_2c90e5bb681ce128016882fd155918e3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_2c90e5bb681ce128016882fd155918e3 9999999, fine_2c90e5bb681ce128016882fd155918e3 10000000, fine_2c90e5bb681ce128016882fd155918e3 30000000, fine_2c90e5bb681ce128016882fd155918e3 30000001) =
    (false, true, true, false) := by decide

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文
第七条　大会主席团或者常务委员会收到罢免案，县级人民代表大会常务委员会收到罢免要求后，应及时组织调查，核实情况。审议罢免案时，提案人应到会回答问题。被提出罢免的代表有权在罢免该代表的会议上提出申辩意见，也可以书面提出申辩意见。主席团或县级人民代表大会常务委员会应当将罢免案或罢免要求连同被提出罢免的代表的书面申辩意见印发全体会议或原选区选民。
罢免案在交付大会表决前，提案人要求撤回，应当以书面形式提出，写明撤回理由，经主席团或者常务委员会主任会议同意，会议对该项罢免案的审议即行终止。
联名提出罢免要求的选民要求撤回罢免要求，应当自提出罢免要求之日起的十五日内以书面形式提出，写明撤回的理由，县级人民代表大会常务委员会不再将罢免要求交原选区选民表决。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016128610bd3202d := remaining .day 15
theorem rule_4028abcc61277793016128610bd3202d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128610bd3202d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128610bd3202d .day 14, left_4028abcc61277793016128610bd3202d .day 15, left_4028abcc61277793016128610bd3202d .day 16, left_4028abcc61277793016128610bd3202d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文
第三十九条　提出仲裁要求的当事人应当自其知道或者应当知道其权利被侵犯之日起一年内向劳动争议仲裁委员会提出书面申请。仲裁裁决应当自受理仲裁申请之日起四十五日内作出。对仲裁裁决无异议的，当事人应当履行。
期限余量 · 「自受理仲裁申请之日起四十五日内」
-/
def left_ff8080816fbc57c101710674f39778ae := remaining .day 45
theorem rule_ff8080816fbc57c101710674f39778ae (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c101710674f39778ae .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (left_ff8080816fbc57c101710674f39778ae .day 44, left_ff8080816fbc57c101710674f39778ae .day 45, left_ff8080816fbc57c101710674f39778ae .day 46, left_ff8080816fbc57c101710674f39778ae .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文
第三十七条　违反本条例规定，公共供水企业管网漏损率超过国家和行业标准的，由节约用水主管部门责令限期改正；逾期未改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_2c90e5bb681ce128016882fae06918d0 := inBand 5000000 20000000
theorem rule_2c90e5bb681ce128016882fae06918d0 (fen : Nat) :
    fine_2c90e5bb681ce128016882fae06918d0 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_2c90e5bb681ce128016882fae06918d0 4999999, fine_2c90e5bb681ce128016882fae06918d0 5000000, fine_2c90e5bb681ce128016882fae06918d0 20000000, fine_2c90e5bb681ce128016882fae06918d0 20000001) =
    (false, true, true, false) := by decide

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文
第三十四条　违反本条例规定，建设工程项目的设计单位未按照节能标准和规范进行设计的，由县级以上人民政府住房和城乡建设部门责令修改，未进行修改的，给予警告，处10万元以上30万元以下罚款。
罚款区间 · 「10万元以上30万元以下罚款」
-/
def fine_ff80818189b5beeb018a1b122b7464ae := inBand 10000000 30000000
theorem rule_ff80818189b5beeb018a1b122b7464ae (fen : Nat) :
    fine_ff80818189b5beeb018a1b122b7464ae fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff80818189b5beeb018a1b122b7464ae 9999999, fine_ff80818189b5beeb018a1b122b7464ae 10000000, fine_ff80818189b5beeb018a1b122b7464ae 30000000, fine_ff80818189b5beeb018a1b122b7464ae 30000001) =
    (false, true, true, false) := by decide

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文
第三十六条　中介服务机构及其执业人员违反本条例规定有下列情形之一的，由相关行政管理部门给予警告并责令限期改正，没收违法所得；逾期不改正的，处五千元以上三万元以下罚款；情节严重的，依法吊销营业执照、许可证；给其他中介服务机构、委托人或者他人造成损失的，依法承担赔偿责任：
（一）聘用与自身服务范围存在隶属关系的行政审批部门的在职人员、退休人员的；
（二）未在经营场所或者门户网站公示服务内容或者违反公示内容提供中介服务的；
（三）利用非法手段干预网上中介服务交易平台运营、服务、监管的；
（四）未依据行业收费标准收取费用或者通过分解收费项目、重复收取费用、扩大收费范围、减少服务内容和降低服务质量等变相提高收费标准的；
（五）除法律法规另有规定外，中介服务机构执业人员以同一执业资格在多个同类行业中介服务机构任职的；
（六）未按照规定期限保存中介服务执业记录的。
行业协会组织本行业中介服务机构实施前款行为的，由其业务主管单位依法给予处罚；情节严重的，由登记机关依法撤销登记或者吊销法人登记证书。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081818c00dae5018c1ffa5c217495 := inBand 500000 3000000
theorem rule_ff8081818c00dae5018c1ffa5c217495 (fen : Nat) :
    fine_ff8081818c00dae5018c1ffa5c217495 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081818c00dae5018c1ffa5c217495 499999, fine_ff8081818c00dae5018c1ffa5c217495 500000, fine_ff8081818c00dae5018c1ffa5c217495 3000000, fine_ff8081818c00dae5018c1ffa5c217495 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文
第二十四条　行政执法机关对依法应当受理的各项许可、确认、裁决等申请事项，应当在法律、法规、规章规定的期限内审查、办结。
法律、法规、规章对审查和办结时限未作明确规定的，行政执法机关应当在收到申请之日起5个工作日内进行审查，对因不符合法定条件不能办理的，应当书面通知当事人，一次性告知其不予办理的依据和理由；对符合法定条件的，应当在20个工作日内办结；逾期不能办结的，在期满前报经本机关主要负责人批准，可适当延长办理期限并告知申请人，但延长时限最多不超过10个工作日。
期限余量 · 「20个工作日内」
-/
def left_ff80808171e9e1810171ede4c219076d := remaining .workday 20
theorem rule_ff80808171e9e1810171ede4c219076d (used : Nat) :
    (∃ r : Int, left_ff80808171e9e1810171ede4c219076d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808171e9e1810171ede4c219076d .workday 19, left_ff80808171e9e1810171ede4c219076d .workday 20, left_ff80808171e9e1810171ede4c219076d .workday 21, left_ff80808171e9e1810171ede4c219076d .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文
第十一条　有下列情形之一的，信息系统运营、使用单位应当到所在地公安机关备案：
（一）已投入运行的第二级以上的信息系统，应当在安全保护等级确定后三十日内，到市公安机关备案；新建成的第二级以上的信息系统，应当在投入运行后三十日内，到市公安机关备案；
（二）属于跨省或者全国统一联网运行的信息系统在本省运行、应用的分支系统以及省直单位信息系统，由省电信主管部门、省直单位到省公安机关备案，但省级分支机构的上级主管部门已到国务院有关部门备案的除外；
（三）属于因信息系统的结构、处理流程、服务内容等发生重大变化，导致安全保护等级变更的，应当自变更之日起三十日内，到原受理备案的公安机关重新备案。
公安机关应当自收到备案材料之日起十个工作日内进行审核。符合安全等级保护要求的，颁发《信息系统安全等级保护备案证明》；不符合安全等级保护要求的，书面告知并说明理由。
期限余量 · 「自变更之日起三十日内」
-/
def left_4028abcc61277793016127ef01872ed4 := remaining .day 30
theorem rule_4028abcc61277793016127ef01872ed4 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ef01872ed4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ef01872ed4 .day 29, left_4028abcc61277793016127ef01872ed4 .day 30, left_4028abcc61277793016127ef01872ed4 .day 31, left_4028abcc61277793016127ef01872ed4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文
第十三条　财政部门应当自接到财政检查报告之日起30日内作出检查结论或者行政处理、处罚决定，送达被监督单位或者个人。
被监督单位或者个人不服行政处理、处罚决定的，可以依法申请行政复议或者提起行政诉讼。复议或者诉讼期间，不停止执行处理、处罚决定，法律另有规定的除外。
期限余量 · 「自接到财政检查报告之日起30日内」
-/
def left_4028abcc61277793016127fdd3863ee7 := remaining .day 30
theorem rule_4028abcc61277793016127fdd3863ee7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fdd3863ee7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fdd3863ee7 .day 29, left_4028abcc61277793016127fdd3863ee7 .day 30, left_4028abcc61277793016127fdd3863ee7 .day 31, left_4028abcc61277793016127fdd3863ee7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文
第二十七条　从事旅游观光、休闲渔业等经营性活动的船舶经营者未登记乘船人员身份信息或者未对随船携带的物品进行安全检查的，责令改正，处警告或者五百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819dba1254019dd1b7e1714083 := inBand 200000 1000000
theorem rule_ff8081819dba1254019dd1b7e1714083 (fen : Nat) :
    fine_ff8081819dba1254019dd1b7e1714083 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819dba1254019dd1b7e1714083 199999, fine_ff8081819dba1254019dd1b7e1714083 200000, fine_ff8081819dba1254019dd1b7e1714083 1000000, fine_ff8081819dba1254019dd1b7e1714083 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文
第七条　对道路交通安全违法行为处以不超过200元的罚款，可以当场作出罚款决定，并出具行政处罚决定书。
当事人应当自收到罚款的行政处罚决定书之日起十五日内到指定的银行缴纳罚款。
有下列情形之一的，可以当场收缴罚款：
（一）对行人、乘车人、非机动车驾驶人作出的罚款决定，当事人无异议的；
（二）对机动车驾驶人当场作出50元以下的罚款决定，不当场收缴事后难以执行的；
（三）在边远、交通不便地区对机动车驾驶人作出的罚款决定，当事人向指定的银行缴纳罚款确有困难，经当事人提出的。
期限余量 · 「自收到罚款的行政处罚决定书之日起十五日内」
-/
def left_ff8080816f65c379016f83691be03055 := remaining .day 15
theorem rule_ff8080816f65c379016f83691be03055 (used : Nat) :
    (∃ r : Int, left_ff8080816f65c379016f83691be03055 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816f65c379016f83691be03055 .day 14, left_ff8080816f65c379016f83691be03055 .day 15, left_ff8080816f65c379016f83691be03055 .day 16, left_ff8080816f65c379016f83691be03055 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文
第四十七条　违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，处1000元以上3000元以下的罚款；情节严重的，由原许可机关吊销道路运输经营许可证：
（一）客运班车擅自停班；
（二）包车客运运送零散旅客或者异地经营。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def fine_ff8081818c00e12e018c1ff7fc1c6514 := inBand 100000 300000
theorem rule_ff8081818c00e12e018c1ff7fc1c6514 (fen : Nat) :
    fine_ff8081818c00e12e018c1ff7fc1c6514 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081818c00e12e018c1ff7fc1c6514 99999, fine_ff8081818c00e12e018c1ff7fc1c6514 100000, fine_ff8081818c00e12e018c1ff7fc1c6514 300000, fine_ff8081818c00e12e018c1ff7fc1c6514 300001) =
    (false, true, true, false) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文
第十八条　邮政企业应当向社会公布服务监督电话号码，采取设置监督信箱、电子邮箱、受理用户来信来访等方式，接受社会和用户对其服务质量和服务工作的监督和投诉。邮政企业应当自接到投诉之日起三十日内将投诉的处理结果答复投诉人。
用户对邮政企业的处理结果不满意，或者邮政企业在规定时限内未作答复的，可以向邮政管理部门提出申诉。邮政管理部门应当自接到申诉之日起三十日内予以答复。
期限余量 · 「自接到投诉之日起三十日内」
-/
def left_ff80818189b5beeb018a1b144c0764cb := remaining .day 30
theorem rule_ff80818189b5beeb018a1b144c0764cb (used : Nat) :
    (∃ r : Int, left_ff80818189b5beeb018a1b144c0764cb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818189b5beeb018a1b144c0764cb .day 29, left_ff80818189b5beeb018a1b144c0764cb .day 30, left_ff80818189b5beeb018a1b144c0764cb .day 31, left_ff80818189b5beeb018a1b144c0764cb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文
第二十八条　铁路运输企业应当公开涉及铁路安全相关事项的办理渠道、流程、期限和费用标准，公示办理单位及联系方式，接受铁路监督管理部门的监督管理，配合铁路沿线市、县人民政府做好铁路安全管理工作。
依法应当征得铁路运输企业同意方能从事的施工、建设、经营等活动，铁路运输企业应当自收到申请之日起十个工作日内书面答复；依法需要安全评估或者专家论证的，安全评估或者专家论证的时间不计算在铁路运输企业的答复时限内，铁路运输企业应当书面告知评估论证所需时间。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff80808176d5cbce0176d6c6ac2b0362 := remaining .workday 10
theorem rule_ff80808176d5cbce0176d6c6ac2b0362 (used : Nat) :
    (∃ r : Int, left_ff80808176d5cbce0176d6c6ac2b0362 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808176d5cbce0176d6c6ac2b0362 .workday 9, left_ff80808176d5cbce0176d6c6ac2b0362 .workday 10, left_ff80808176d5cbce0176d6c6ac2b0362 .workday 11, left_ff80808176d5cbce0176d6c6ac2b0362 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文
第十八条　抗震设防重大工程和可能发生严重次生灾害的建设工程，应当在项目选址、可行性研究前进行地震安全性评价。地震安全性评价报告，除根据有关规定由国务院地震工作主管部门审定的外，由省地震工作主管部门负责审定，并确定抗震设防要求。
前款规定以外的一般建设工程，应当按照地震烈度区划图或者地震动参数区划图确定抗震设防要求。建设单位应当在领取建设施工许可证后10日内，将抗震设防要求的采用情况报当地地震工作主管部门备案。
学校、幼儿园、医院、大型文体场馆、大型商业设施等人员密集场所的建设工程，应当按照高于当地房屋建筑的抗震设防要求进行设计和施工，增强抗震设防能力。
期限余量 · 「10日内」
-/
def left_4028abcc61277793016128014cb942c4 := remaining .day 10
theorem rule_4028abcc61277793016128014cb942c4 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128014cb942c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016128014cb942c4 .day 9, left_4028abcc61277793016128014cb942c4 .day 10, left_4028abcc61277793016128014cb942c4 .day 11, left_4028abcc61277793016128014cb942c4 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文
第三十五条　省、市、县人民代表大会常务委员会批准本级决算后，财政部门应当在二十日内向本级各部门批复决算，并将批复部门决算的文件抄送本级人民代表大会有关专门委员会、常务委员会有关工作机构。
省、市、县人民政府应当及时汇总下一级人民政府报送备案的决算，报本级人民代表大会常务委员会备案。
期限余量 · 「二十日内」
-/
def left_ff808181927f09310193ec64d309245f := remaining .day 20
theorem rule_ff808181927f09310193ec64d309245f (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193ec64d309245f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f09310193ec64d309245f .day 19, left_ff808181927f09310193ec64d309245f .day 20, left_ff808181927f09310193ec64d309245f .day 21, left_ff808181927f09310193ec64d309245f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文
第三十条　住所地在本省的网络食品交易第三方平台提供者，应当自取得电信业务经营许可后三十个工作日内，向省市场监督管理部门备案。
住所地在省外的网络食品交易第三方平台提供者，应当自在本省提供网络食品交易服务之日起三十个工作日内，将其实际运营机构名称、地址、负责人、联系方式等相关信息，向省市场监督管理部门备案。
网络食品交易第三方平台提供者在本省设立的分支机构，应当自设立之日起三十个工作日内，将其机构名称、地址、负责人、联系方式等相关信息，向所在地的县市场监督管理部门备案。
通过自建网站交易的食品生产经营者，应当自取得电信业务经营许可之日起三十个工作日内，向所在地的县市场监督管理部门备案。
期限余量 · 「自取得电信业务经营许可之日起三十个工作日内」
-/
def left_ff8081819dba131e019dd1d9f1fa4fec := remaining .workday 30
theorem rule_ff8081819dba131e019dd1d9f1fa4fec (used : Nat) :
    (∃ r : Int, left_ff8081819dba131e019dd1d9f1fa4fec .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081819dba131e019dd1d9f1fa4fec .workday 29, left_ff8081819dba131e019dd1d9f1fa4fec .workday 30, left_ff8081819dba131e019dd1d9f1fa4fec .workday 31, left_ff8081819dba131e019dd1d9f1fa4fec .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文
第三十二条　违反本条例规定，农业投入品生产者、经营者、使用者未按照规定及时回收肥料、农用薄膜等农业投入品的包装物、废弃物，或者未按照规定及时回收农药包装物、废弃物交由专门的机构或者组织进行无害化处理的，由农业农村部门责令改正，处一万元以上十万元以下的罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181922891870192660718095757 := inBand 1000000 10000000
theorem rule_ff808181922891870192660718095757 (fen : Nat) :
    fine_ff808181922891870192660718095757 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181922891870192660718095757 999999, fine_ff808181922891870192660718095757 1000000, fine_ff808181922891870192660718095757 10000000, fine_ff808181922891870192660718095757 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
