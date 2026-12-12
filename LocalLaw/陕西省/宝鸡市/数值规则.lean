import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文
第六条　下列规范性文件，应当自发布之日起三十日内由制定机关报送市人大常委会备案：
（一）市人民政府的规章；
（二）市人民政府及其办公室的规范性文件；
（三）市监察委员会的规范性文件；
（四）市中级人民法院、市人民检察院的规范性文件；
（五）地方性法规授权市人民政府及其工作部门制定的规范性文件；
（六）县（区）人大及其常委会的决议、决定等规范性文件；
（七）其他依法应当报送备案的涉及公民、法人和其他组织权利义务，具有普遍约束力，在一定时期内反复适用的文件。
期限余量 · 「自发布之日起三十日内」
-/
def left_ff808181915044450191971e706e1ade := remaining .day 30
theorem rule_ff808181915044450191971e706e1ade (used : Nat) :
    (∃ r : Int, left_ff808181915044450191971e706e1ade .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181915044450191971e706e1ade .day 29, left_ff808181915044450191971e706e1ade .day 30, left_ff808181915044450191971e706e1ade .day 31, left_ff808181915044450191971e706e1ade .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第十四条　公安机关应当自收到养犬登记申请材料之日起十个工作日内完成审核。符合登记条件的，发放养犬登记证和犬牌，并为犬只植入电子标识。不符合登记条件的，不予登记，并书面说明理由。
期限余量 · 「自收到养犬登记申请材料之日起十个工作日内」
-/
def left_ff8081817f420ac8017f79d1c00e0713 := remaining .workday 10
theorem rule_ff8081817f420ac8017f79d1c00e0713 (used : Nat) :
    (∃ r : Int, left_ff8081817f420ac8017f79d1c00e0713 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817f420ac8017f79d1c00e0713 .workday 9, left_ff8081817f420ac8017f79d1c00e0713 .workday 10, left_ff8081817f420ac8017f79d1c00e0713 .workday 11, left_ff8081817f420ac8017f79d1c00e0713 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文
第三十一条　违反本条例第二十一条规定，由文物行政主管部门依法处理：
（一）违反第一项规定损毁周原遗址文物保护单位标志的，由县级以上文物行政主管部门给予警告，可以并处五百元以下的罚款，并依法赔偿损失；
（二）违反第二项规定的，由县级以上文物行政主管部门责令改正；
（三）违反第三项规定的，由县级以上文物行政主管部门责令限期改正或者恢复原状，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff808181927f0e7b01943aaa21683aa6 := inBand 20000 100000
theorem rule_ff808181927f0e7b01943aaa21683aa6 (fen : Nat) :
    fine_ff808181927f0e7b01943aaa21683aa6 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181927f0e7b01943aaa21683aa6 19999, fine_ff808181927f0e7b01943aaa21683aa6 20000, fine_ff808181927f0e7b01943aaa21683aa6 100000, fine_ff808181927f0e7b01943aaa21683aa6 100001) =
    (false, true, true, false) := by decide

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文
第四十五条　城市公共交通企业以外的单位或者个人擅自从事城市公共交通线路运营的，由市交通运输主管部门责令停止运营，没收违法所得，并处违法所得1倍以上5倍以下的罚款；没有违法所得或者违法所得不足1万元的，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_ff80818199e72c4f0199ec0d4bee0f20 := inBand 1000000 5000000
theorem rule_ff80818199e72c4f0199ec0d4bee0f20 (fen : Nat) :
    fine_ff80818199e72c4f0199ec0d4bee0f20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818199e72c4f0199ec0d4bee0f20 999999, fine_ff80818199e72c4f0199ec0d4bee0f20 1000000, fine_ff80818199e72c4f0199ec0d4bee0f20 5000000, fine_ff80818199e72c4f0199ec0d4bee0f20 5000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文
第三十七条　违反本条例第二十条第二款规定的，由市容环卫行政主管部门责令停止违法行为；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818def4e1c018e5494dceb7a34 := inBand 5000 20000
theorem rule_ff8081818def4e1c018e5494dceb7a34 (fen : Nat) :
    fine_ff8081818def4e1c018e5494dceb7a34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818def4e1c018e5494dceb7a34 4999, fine_ff8081818def4e1c018e5494dceb7a34 5000, fine_ff8081818def4e1c018e5494dceb7a34 20000, fine_ff8081818def4e1c018e5494dceb7a34 20001) =
    (false, true, true, false) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第六十七条　违反本条例第五十一条第一款规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应对措施的，由市、县（区）人民政府确定的监督管理部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819fad3f6e019fd64601ef33fe := inBand 1000000 10000000
theorem rule_ff8081819fad3f6e019fd64601ef33fe (fen : Nat) :
    fine_ff8081819fad3f6e019fd64601ef33fe fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819fad3f6e019fd64601ef33fe 999999, fine_ff8081819fad3f6e019fd64601ef33fe 1000000, fine_ff8081819fad3f6e019fd64601ef33fe 10000000, fine_ff8081819fad3f6e019fd64601ef33fe 10000001) =
    (false, true, true, false) := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文
第二十七条　违反本条例规定，有下列行为之一的，由城市管理执法主管部门按以下规定予以处罚。
（一）将餐厨废弃物擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的餐厨废弃物的，责令改正，处一百元以上一千元以下的罚款；
（二）产生、收集餐厨废弃物的单位和其他生产经营者未将餐厨废弃物交由具备相应资质条件的单位进行无害化处理的，责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819fad4019019fd65a71c44b66 := inBand 10000 100000
theorem rule_ff8081819fad4019019fd65a71c44b66 (fen : Nat) :
    fine_ff8081819fad4019019fd65a71c44b66 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819fad4019019fd65a71c44b66 9999, fine_ff8081819fad4019019fd65a71c44b66 10000, fine_ff8081819fad4019019fd65a71c44b66 100000, fine_ff8081819fad4019019fd65a71c44b66 100001) =
    (false, true, true, false) := by decide

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文
第三十七条　违反本条例第二十四条第一款第三项规定，使用剧毒、高毒农药的，由县级人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819fad3f6e019fd65abfc13502 := inBand 100000 1000000
theorem rule_ff8081819fad3f6e019fd65abfc13502 (fen : Nat) :
    fine_ff8081819fad3f6e019fd65abfc13502 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819fad3f6e019fd65abfc13502 99999, fine_ff8081819fad3f6e019fd65abfc13502 100000, fine_ff8081819fad3f6e019fd65abfc13502 1000000, fine_ff8081819fad3f6e019fd65abfc13502 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
