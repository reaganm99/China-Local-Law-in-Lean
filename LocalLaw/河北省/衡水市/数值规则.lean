import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第二十八条　被收容的依法登记的走失犬只，犬只收容所应当及时通知养犬人认领，养犬人应当自收到通知之日起三日内凭养犬登记证到犬只收容所认领。
逾期不认领的走失犬只、无主犬只、养犬人送交的犬只和因养犬人违反本条例规定被没收的犬只，经检疫合格的，可以由符合本条例规定养犬条件的个人或者单位申请领养。
期限余量 · 「自收到通知之日起三日内」
-/
def left_ff8081817e008c43017e056dc87d0ea1 := remaining .day 3
theorem rule_ff8081817e008c43017e056dc87d0ea1 (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e056dc87d0ea1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817e008c43017e056dc87d0ea1 .day 2, left_ff8081817e008c43017e056dc87d0ea1 .day 3, left_ff8081817e008c43017e056dc87d0ea1 .day 4, left_ff8081817e008c43017e056dc87d0ea1 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文
第四十三条　违反本条例第十八条第一款规定，侵占、毁坏或者擅自移动地下水监测设施设备及其标志的，由水行政、自然资源、生态环境主管部门根据职责分工责令停止违法行为，限期采取补救措施，处三万元以上十万元以下罚款；逾期不采取补救措施的，由水行政、自然资源、生态环境主管部门组织补救，所需费用由违法行为人承担。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff808181927f127601961d8099c65e4f := inBand 3000000 10000000
theorem rule_ff808181927f127601961d8099c65e4f (fen : Nat) :
    fine_ff808181927f127601961d8099c65e4f fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181927f127601961d8099c65e4f 2999999, fine_ff808181927f127601961d8099c65e4f 3000000, fine_ff808181927f127601961d8099c65e4f 10000000, fine_ff808181927f127601961d8099c65e4f 10000001) =
    (false, true, true, false) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第四十七条　建设单位违反本条例第十八条第一款规定，未按照一户一表、水表出户、计量到户的要求进行设计和建设的,由城市供水行政主管部门责令限期改正；逾期不改正的，可以处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff808181844230ec0185762e6b5114bf := inBand 3000000 10000000
theorem rule_ff808181844230ec0185762e6b5114bf (fen : Nat) :
    fine_ff808181844230ec0185762e6b5114bf fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181844230ec0185762e6b5114bf 2999999, fine_ff808181844230ec0185762e6b5114bf 3000000, fine_ff808181844230ec0185762e6b5114bf 10000000, fine_ff808181844230ec0185762e6b5114bf 10000001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第四十二条　违反本条例第二十四条规定施工作业的，责令限期改正；逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8080816ecb2302016eda62f7b160c3 := inBand 100000 500000
theorem rule_ff8080816ecb2302016eda62f7b160c3 (fen : Nat) :
    fine_ff8080816ecb2302016eda62f7b160c3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816ecb2302016eda62f7b160c3 99999, fine_ff8080816ecb2302016eda62f7b160c3 100000, fine_ff8080816ecb2302016eda62f7b160c3 500000, fine_ff8080816ecb2302016eda62f7b160c3 500001) =
    (false, true, true, false) := by decide

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文
第十八条　违反本规定第十三条，在禁止焚烧的区域和时段露天焚烧秸秆、落叶、枯草等产生烟尘污染的物质的，由乡镇人民政府、街道办事处责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a64019ff8ee713a1429 := inBand 50000 200000
theorem rule_ff8081819ff54a64019ff8ee713a1429 (fen : Nat) :
    fine_ff8081819ff54a64019ff8ee713a1429 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a64019ff8ee713a1429 49999, fine_ff8081819ff54a64019ff8ee713a1429 50000, fine_ff8081819ff54a64019ff8ee713a1429 200000, fine_ff8081819ff54a64019ff8ee713a1429 200001) =
    (false, true, true, false) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第十一条　经营快递业务，应当依法取得快递业务经营许可；未经许可，任何单位和个人不得经营快递业务。
快递经营企业设立分支机构，应当依法办理市场主体登记，并向分支机构所在地邮政管理部门备案，取得分支机构名录。
快递经营企业及其分支机构可以根据业务需要开办快递末端网点，并应当自开办之日起二十日内向所在地邮政管理部门备案。
期限余量 · 「自开办之日起二十日内」
-/
def left_ff808181844232f70185763129b05cc1 := remaining .day 20
theorem rule_ff808181844232f70185763129b05cc1 (used : Nat) :
    (∃ r : Int, left_ff808181844232f70185763129b05cc1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181844232f70185763129b05cc1 .day 19, left_ff808181844232f70185763129b05cc1 .day 20, left_ff808181844232f70185763129b05cc1 .day 21, left_ff808181844232f70185763129b05cc1 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文
第三十三条　违反本条例第二十四条第二款规定，隐匿文物不报或者拒不上交的，由市、县（市、区）人民政府文物行政主管部门会同公安机关追缴文物；情节严重的，处五千元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817cbadfae017ccb440c56547a := inBand 500000 5000000
theorem rule_ff8081817cbadfae017ccb440c56547a (fen : Nat) :
    fine_ff8081817cbadfae017ccb440c56547a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817cbadfae017ccb440c56547a 499999, fine_ff8081817cbadfae017ccb440c56547a 500000, fine_ff8081817cbadfae017ccb440c56547a 5000000, fine_ff8081817cbadfae017ccb440c56547a 5000001) =
    (false, true, true, false) := by decide

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文
第三十一条　违反本条例规定，有关单位未按规定参加消除病媒生物活动或者病媒生物密度超出国家规定标准的，由市、县级卫生健康行政主管部门责令限期改正；逾期不改正的，给予警告，并可处一百元以上二千元以下罚款。
罚款区间 · 「一百元以上二千元以下罚款」
-/
def fine_ff8081818e750bc6018edfc1e15b0d58 := inBand 10000 200000
theorem rule_ff8081818e750bc6018edfc1e15b0d58 (fen : Nat) :
    fine_ff8081818e750bc6018edfc1e15b0d58 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 190000 :=
  offset_iff 10000 200000 fen (by decide)
example : (fine_ff8081818e750bc6018edfc1e15b0d58 9999, fine_ff8081818e750bc6018edfc1e15b0d58 10000, fine_ff8081818e750bc6018edfc1e15b0d58 200000, fine_ff8081818e750bc6018edfc1e15b0d58 200001) =
    (false, true, true, false) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第四十条　业主委员会应当与业主大会选聘的物业服务人订立书面物业服务合同。
物业服务企业应当自物业服务合同签订之日起十五日内，将物业服务合同报县（市、区）住房和城乡建设主管部门备案。
期限余量 · 「自物业服务合同签订之日起十五日内」
-/
def left_ff808181987f0d79019888d4a0f04fd5 := remaining .day 15
theorem rule_ff808181987f0d79019888d4a0f04fd5 (used : Nat) :
    (∃ r : Int, left_ff808181987f0d79019888d4a0f04fd5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181987f0d79019888d4a0f04fd5 .day 14, left_ff808181987f0d79019888d4a0f04fd5 .day 15, left_ff808181987f0d79019888d4a0f04fd5 .day 16, left_ff808181987f0d79019888d4a0f04fd5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文
第十四条　本市实施非道路移动机械使用登记管理制度。非道路移动机械应当检测合格后进行信息编码登记。
在本市工业企业、建筑施工以及市政工程中使用的非道路移动机械未经生态环境主管部门信息编码登记或者与登记信息不一致的，由生态环境主管部门责令限期改正；逾期不改正的，对使用者处每台五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff808181927f1276019642cf3bce6bf7 := inBand 50000 100000
theorem rule_ff808181927f1276019642cf3bce6bf7 (fen : Nat) :
    fine_ff808181927f1276019642cf3bce6bf7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808181927f1276019642cf3bce6bf7 49999, fine_ff808181927f1276019642cf3bce6bf7 50000, fine_ff808181927f1276019642cf3bce6bf7 100000, fine_ff808181927f1276019642cf3bce6bf7 100001) =
    (false, true, true, false) := by decide

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文
第二十九条　违反本条例第二十二条规定，拒不开展生态环境教育活动的，由生态环境主管部门责令限期改正；拒不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80808172b5fee80172d9ff9efc100f := inBand 1000000 3000000
theorem rule_ff80808172b5fee80172d9ff9efc100f (fen : Nat) :
    fine_ff80808172b5fee80172d9ff9efc100f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808172b5fee80172d9ff9efc100f 999999, fine_ff80808172b5fee80172d9ff9efc100f 1000000, fine_ff80808172b5fee80172d9ff9efc100f 3000000, fine_ff80808172b5fee80172d9ff9efc100f 3000001) =
    (false, true, true, false) := by decide

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文
第四十七条　违反本条例第二十条第二款规定，未开展水平衡测试的，由水行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181987f0dd7019888d5753454f1 := inBand 1000000 10000000
theorem rule_ff808181987f0dd7019888d5753454f1 (fen : Nat) :
    fine_ff808181987f0dd7019888d5753454f1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181987f0dd7019888d5753454f1 999999, fine_ff808181987f0dd7019888d5753454f1 1000000, fine_ff808181987f0dd7019888d5753454f1 10000000, fine_ff808181987f0dd7019888d5753454f1 10000001) =
    (false, true, true, false) := by decide

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文
第三十四条　违反本条例第三十条第一项、第二项、第三项规定的，分别按照《中华人民共和国渔业法》第三十八条、《河北省水污染防治条例》第七十一条、《河北省湿地保护条例》第四十二条的规定予以处罚。
违反本条例第三十条第四项规定，进行人工水产养殖的，由环境保护主管部门责令停止违法行为，处三千元以上一万元以下的罚款。
违反本条例第三十条第五项规定，向水体丢弃农药、农药包装物或者清洗施药器械的，按照《河北省水污染防治条例》第七十一条的规定予以处罚。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_2c90e5b9688824190168a7177ae60854 := inBand 300000 1000000
theorem rule_2c90e5b9688824190168a7177ae60854 (fen : Nat) :
    fine_2c90e5b9688824190168a7177ae60854 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_2c90e5b9688824190168a7177ae60854 299999, fine_2c90e5b9688824190168a7177ae60854 300000, fine_2c90e5b9688824190168a7177ae60854 1000000, fine_2c90e5b9688824190168a7177ae60854 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
