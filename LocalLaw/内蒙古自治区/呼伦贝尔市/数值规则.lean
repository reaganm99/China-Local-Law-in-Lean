import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文
第十八条　违反本条例规定，在保护区内进行砍伐、放牧、狩猎、捕捞、放生、采药、烧荒、葬坟、打拉烧柴、采集林副产品等活动的单位和个人，由保护区管理机构责令其停止违法行为，没收违法所得，可以查封、扣押有关设施、设备、物品；对保护区造成破坏的，依法承担赔偿责任，并对个人处以300元以上2000元以下的罚款，对单位处以5000元以上1万元以下的罚款。
违反本条例规定，在保护区内进行开垦、开矿、采石、挖沙、取土等活动的单位和个人，由保护区管理机构责令其停止违法行为，查封、扣押实施违法行为的工具及施工机械、设备，没收违法所得，限期恢复原状，并对个人处以2000元以上5000元以下的罚款，对单位处以5000元以上1万元以下的罚款。
罚款区间 · 「2000元以上5000元以下的罚款」
-/
def fine_2c90e5ba65c68cf70167e9a782d34883 := inBand 200000 500000
theorem rule_2c90e5ba65c68cf70167e9a782d34883 (fen : Nat) :
    fine_2c90e5ba65c68cf70167e9a782d34883 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167e9a782d34883 199999, fine_2c90e5ba65c68cf70167e9a782d34883 200000, fine_2c90e5ba65c68cf70167e9a782d34883 500000, fine_2c90e5ba65c68cf70167e9a782d34883 500001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文
第六十七条　违反本条例规定，违规搭建生产生活用房和畜禽养殖棚圈的，由苏木乡镇人民政府、街道办事处责令限期拆除；逾期不拆除的，处500元以上3000元以下罚款。
罚款区间 · 「500元以上3000元以下罚款」
-/
def fine_ff80818185e7f939018600b9e4f0319e := inBand 50000 300000
theorem rule_ff80818185e7f939018600b9e4f0319e (fen : Nat) :
    fine_ff80818185e7f939018600b9e4f0319e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff80818185e7f939018600b9e4f0319e 49999, fine_ff80818185e7f939018600b9e4f0319e 50000, fine_ff80818185e7f939018600b9e4f0319e 300000, fine_ff80818185e7f939018600b9e4f0319e 300001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文
第十八条　经确定公布的历史建筑，自公布之日起60日内，由市、旗（市、区）人民政府设置历史建筑保护标志。
期限余量 · 「自公布之日起60日内」
-/
def left_ff808181927f12760193fd7b9c9d0378 := remaining .day 60
theorem rule_ff808181927f12760193fd7b9c9d0378 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193fd7b9c9d0378 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181927f12760193fd7b9c9d0378 .day 59, left_ff808181927f12760193fd7b9c9d0378 .day 60, left_ff808181927f12760193fd7b9c9d0378 .day 61, left_ff808181927f12760193fd7b9c9d0378 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文
第十六条　养犬人遗失养犬登记证或者犬牌的，应当自遗失之日起十五日内，到原登记机构补办养犬登记证或者犬牌。
登记犬只死亡、失踪或者转让他人的，养犬人应当到原登记机构办理注销或者变更登记。
养犬人放弃饲养犬只且无法自行安置的，应当将犬只送至犬只收容中心，并到原登记机构办理注销登记。
期限余量 · 「自遗失之日起十五日内」
-/
def left_ff80808172b5fee80172bb21e8c60331 := remaining .day 15
theorem rule_ff80808172b5fee80172bb21e8c60331 (used : Nat) :
    (∃ r : Int, left_ff80808172b5fee80172bb21e8c60331 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808172b5fee80172bb21e8c60331 .day 14, left_ff80808172b5fee80172bb21e8c60331 .day 15, left_ff80808172b5fee80172bb21e8c60331 .day 16, left_ff80808172b5fee80172bb21e8c60331 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文
第四十二条　违反本条例规定，个人随地吐痰、便溺，乱扔果皮、纸屑、烟头、口香糖、包装物的，责令改正；拒不改正的，处50元以上200元以下罚款。
罚款区间 · 「50元以上200元以下罚款」
-/
def fine_ff8081819ff54a6401a118eac83e0e45 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a118eac83e0e45 (fen : Nat) :
    fine_ff8081819ff54a6401a118eac83e0e45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a118eac83e0e45 4999, fine_ff8081819ff54a6401a118eac83e0e45 5000, fine_ff8081819ff54a6401a118eac83e0e45 20000, fine_ff8081819ff54a6401a118eac83e0e45 20001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文
第二十九条　因抢险救灾或者处置突发事件等紧急情况，确需移植、砍伐城镇树木或者临时占用绿地的，可以先行移植、砍伐或者临时占用，并及时告知城镇绿化主管部门和树木管理单位或者绿地管理单位。在险情排除后五个工作日内，应当补办相关审批手续。造成公民、法人和其他组织财产损失的，应当按照国家和自治区有关规定给予补偿。
期限余量 · 「五个工作日内」
-/
def left_ff8081819aedd494019b4946fe5211ed := remaining .workday 5
theorem rule_ff8081819aedd494019b4946fe5211ed (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b4946fe5211ed .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819aedd494019b4946fe5211ed .workday 4, left_ff8081819aedd494019b4946fe5211ed .workday 5, left_ff8081819aedd494019b4946fe5211ed .workday 6, left_ff8081819aedd494019b4946fe5211ed .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文
第二十五条　非道路移动机械应当实行排放标志管理制度。对非道路移动机械装用的发动机，根据其所能达到的排放阶段标准进行标志。市人民政府生态环境主管部门根据大气污染防治需要，会同有关部门制定本市的非道路移动机械标志管理规定。
新增的非道路移动机械，其所有人应当在购买之日起三十日内，向所在地的行业主管部门报送非道路移动机械的排气污染相关信息；现有非道路移动机械的所有人应当按照新增非道路移动机械的报送程序进行报送。
期限余量 · 「三十日内」
-/
def left_ff8081819ff54ab801a056f143e03706 := remaining .day 30
theorem rule_ff8081819ff54ab801a056f143e03706 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a056f143e03706 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a056f143e03706 .day 29, left_ff8081819ff54ab801a056f143e03706 .day 30, left_ff8081819ff54ab801a056f143e03706 .day 31, left_ff8081819ff54ab801a056f143e03706 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文
第二十一条　违反本条例规定，毁坏樟子松古树或者其生存环境的，由市人民政府林业和草原主管部门责令停止违法行为，并处罚款：
（一）情节较轻的，每株处200元以上1000元以下罚款；情节严重的，每株处1000元以上5000元以下罚款；造成损失的，依法承担赔偿责任；
（二）造成樟子松古树死亡的，树龄在三百年以上的，每株处以其价值八倍以上十倍以下的罚款；树龄在二百年以上不满三百年的，每株处以其价值五倍以上七倍以下的罚款；树龄在一百年以上不满二百年的，每株处以其价值二倍以上四倍以下的罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff8081818a1cb709018a45c8f2b55773 := inBand 100000 500000
theorem rule_ff8081818a1cb709018a45c8f2b55773 (fen : Nat) :
    fine_ff8081818a1cb709018a45c8f2b55773 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818a1cb709018a45c8f2b55773 99999, fine_ff8081818a1cb709018a45c8f2b55773 100000, fine_ff8081818a1cb709018a45c8f2b55773 500000, fine_ff8081818a1cb709018a45c8f2b55773 500001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文
第三十九条　违反本条例规定，采矿权人未履行或者未完全履行矿山生态修复责任的，由市、旗（市、区）人民政府自然资源主管部门责令限期改正；逾期不改正的，处10万元以上50万元以下的罚款，情节严重的，吊销采矿许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def fine_ff8081818f19d3bc018f6088c0df50f1 := inBand 10000000 50000000
theorem rule_ff8081818f19d3bc018f6088c0df50f1 (fen : Nat) :
    fine_ff8081818f19d3bc018f6088c0df50f1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081818f19d3bc018f6088c0df50f1 9999999, fine_ff8081818f19d3bc018f6088c0df50f1 10000000, fine_ff8081818f19d3bc018f6088c0df50f1 50000000, fine_ff8081818f19d3bc018f6088c0df50f1 50000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文
第三十二条　违反本条例第十五条第三项规定，在集中式饮用水水源一级保护区内，从事网箱养殖或者组织进行放养畜禽、旅游、垂钓、漂流、露营、野炊、烧烤、住宿、餐饮经营或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处2万元以上10万元以下的罚款；个人进行放养畜禽、游泳、垂钓、漂流、露营、野炊、烧烤，在饮用水水体洗涤或者实施其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处500元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_ff8081819ff54ab801a056f1eaf1370b := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a056f1eaf1370b (fen : Nat) :
    fine_ff8081819ff54ab801a056f1eaf1370b fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a056f1eaf1370b 1999999, fine_ff8081819ff54ab801a056f1eaf1370b 2000000, fine_ff8081819ff54ab801a056f1eaf1370b 10000000, fine_ff8081819ff54ab801a056f1eaf1370b 10000001) =
    (false, true, true, false) := by decide

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文
第十四条　市、旗（市、区）人民政府文化主管部门根据评审委员会的审议意见，拟定非物质文化遗产代表性传承人推荐人选名单并向社会公示，公示期为二十日。
公民、法人或者其他组织对非物质文化遗产代表性传承人推荐人选有异议的，可以在公示期内实名向市、旗（市、区）人民政府文化主管部门提出。市、旗（市、区）人民政府文化主管部门组织评审委员会复核，应当在收到异议之日起三十日内提出处理意见，以书面形式答复异议方。
市、旗（市、区）人民政府文化主管部门根据审议意见、公示或者复核结果，确定市级、旗（市、区）级非物质文化遗产代表性传承人名单，并予以公布，颁发证书。
期限余量 · 「三十日内」
-/
def left_ff8081817d99878a017d9e77c5570ae8 := remaining .day 30
theorem rule_ff8081817d99878a017d9e77c5570ae8 (used : Nat) :
    (∃ r : Int, left_ff8081817d99878a017d9e77c5570ae8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817d99878a017d9e77c5570ae8 .day 29, left_ff8081817d99878a017d9e77c5570ae8 .day 30, left_ff8081817d99878a017d9e77c5570ae8 .day 31, left_ff8081817d99878a017d9e77c5570ae8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
