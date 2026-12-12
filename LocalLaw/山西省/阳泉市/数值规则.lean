import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第十一条　本办法实施前，开发建设单位、物业服务企业代收且未移交的住宅专项维修资金，应当自本办法实施之日起六十日内，向市、县（区）人民政府住房和城乡建设行政主管部门移交。
业主未交存首期住宅专项维修资金的，应当足额补交。
业主分户账面余额不足首期交存额百分之三十的，应当及时续交。
期限余量 · 「自本办法实施之日起六十日内」
-/
def left_ff808081752b7d43017697d0023d296f := remaining .day 60
theorem rule_ff808081752b7d43017697d0023d296f (used : Nat) :
    (∃ r : Int, left_ff808081752b7d43017697d0023d296f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808081752b7d43017697d0023d296f .day 59, left_ff808081752b7d43017697d0023d296f .day 60, left_ff808081752b7d43017697d0023d296f .day 61, left_ff808081752b7d43017697d0023d296f .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文
第二十一条　建筑施工企业或者农村建筑工匠有下列情形之一的，由县（区）住房和城乡建设主管部门责令停止设计或者施工、限期改正，对个人可以并处五百元以上一千元以下的罚款，对设计、施工、监理单位可以并处二千元以上五千元以下的罚款;构成犯罪的，依法追究刑事责任：
（一）未取得相应资质承揽农村房屋设计、施工业务;
（二）无图纸施工、未按照设计图纸施工或者擅自修改设计图纸施工;
（三）不按照有关技术规定施工;
（四）使用不符合国家规定标准和质量要求的建筑材料、建筑构件。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff8081817fc0f3b7017fd8d053a81d43 := inBand 200000 500000
theorem rule_ff8081817fc0f3b7017fd8d053a81d43 (fen : Nat) :
    fine_ff8081817fc0f3b7017fd8d053a81d43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081817fc0f3b7017fd8d053a81d43 199999, fine_ff8081817fc0f3b7017fd8d053a81d43 200000, fine_ff8081817fc0f3b7017fd8d053a81d43 500000, fine_ff8081817fc0f3b7017fd8d053a81d43 500001) =
    (false, true, true, false) := by decide

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文
第四十一条　违反本条例规定，擅自停止使用节约用水设施的，由城市节约用水行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818199614c1a0199802c38825bb0 := inBand 1000000 5000000
theorem rule_ff80818199614c1a0199802c38825bb0 (fen : Nat) :
    fine_ff80818199614c1a0199802c38825bb0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818199614c1a0199802c38825bb0 999999, fine_ff80818199614c1a0199802c38825bb0 1000000, fine_ff80818199614c1a0199802c38825bb0 5000000, fine_ff80818199614c1a0199802c38825bb0 5000001) =
    (false, true, true, false) := by decide

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文
第十八条　建设单位按照规划代征的城市公共绿化用地，应当自土地手续办理完毕之日起三十日内移交城市绿化行政主管部门。代征的城市公共绿化用地不得挪作他用。
期限余量 · 「自土地手续办理完毕之日起三十日内」
-/
def left_ff8081817fd9862501804607417534bf := remaining .day 30
theorem rule_ff8081817fd9862501804607417534bf (used : Nat) :
    (∃ r : Int, left_ff8081817fd9862501804607417534bf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817fd9862501804607417534bf .day 29, left_ff8081817fd9862501804607417534bf .day 30, left_ff8081817fd9862501804607417534bf .day 31, left_ff8081817fd9862501804607417534bf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文
第四十七条　违反本条例规定，排污单位拒不执行市、县（区）人民政府责令停止工地土石方作业或者建筑拆除施工等重污染天气应急减排措施的，由市、县（区）人民政府确定的监督管理部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181a1440bbc01a1819d5eda1eeb := inBand 1000000 10000000
theorem rule_ff808181a1440bbc01a1819d5eda1eeb (fen : Nat) :
    fine_ff808181a1440bbc01a1819d5eda1eeb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1440bbc01a1819d5eda1eeb 999999, fine_ff808181a1440bbc01a1819d5eda1eeb 1000000, fine_ff808181a1440bbc01a1819d5eda1eeb 10000000, fine_ff808181a1440bbc01a1819d5eda1eeb 10000001) =
    (false, true, true, false) := by decide

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文
第二十六条　配备安全员或者驾驶人的智能网联汽车发生交通事故的，安全员或者驾驶人应当立即停车，保护现场；造成人身伤亡的，安全员或者驾驶人应当立即抢救受伤人员，并迅速报警。
不配备安全员或者驾驶人的智能网联汽车发生交通事故的，车辆的道路测试、示范应用和示范运营主体应当立即报警，保存事故过程信息；造成人身伤亡的，应当立即组织抢救受伤人员。
造成人员重伤或者死亡、车辆损毁的，道路测试、示范应用和示范运营主体应当按照有关规定上报省、市人民政府相关主管部门。
在事故认定后5个工作日内，道路测试、示范应用和示范运营主体应当按照有关规定以书面方式将事故原因、责任认定结果及完整的事故分析报告等相关材料上报省、市人民政府相关主管部门。
期限余量 · 「5个工作日内」
-/
def left_ff8081818c24df58018cce7f027466b2 := remaining .workday 5
theorem rule_ff8081818c24df58018cce7f027466b2 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018cce7f027466b2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818c24df58018cce7f027466b2 .workday 4, left_ff8081818c24df58018cce7f027466b2 .workday 5, left_ff8081818c24df58018cce7f027466b2 .workday 6, left_ff8081818c24df58018cce7f027466b2 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文
第十四条　本市实行非道路移动机械编码登记制度。编码登记应当符合国家统一的编码规则。
购置或者转入的非道路移动机械经排放污染物检验合格的，非道路移动机械所有人应当自购置或者转入之日起十五日内向所在地生态环境主管部门报送或者变更有关编码信息，并按照规定悬挂、粘贴或者喷涂环保标牌。
规划和自然资源、住房和城乡建设、城市管理、交通运输、农业农村等有关部门，应当督促本行业非道路移动机械所有人进行编码登记。
期限余量 · 「自购置或者转入之日起十五日内」
-/
def left_ff808181a1440bbc01a1819e841e1efa := remaining .day 15
theorem rule_ff808181a1440bbc01a1819e841e1efa (used : Nat) :
    (∃ r : Int, left_ff808181a1440bbc01a1819e841e1efa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181a1440bbc01a1819e841e1efa .day 14, left_ff808181a1440bbc01a1819e841e1efa .day 15, left_ff808181a1440bbc01a1819e841e1efa .day 16, left_ff808181a1440bbc01a1819e841e1efa .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文
第三十三条　单位和个人违反本条例规定，随意倾倒、抛洒、堆放城市生活垃圾的，由市、县（区）人民政府城市管理综合行政执法部门责令停止违法行为，限期改正，对单位处以五千元以上五万元以下的罚款；对个人处以二百元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808081736bb19d017451a86dc00f2c := inBand 500000 5000000
theorem rule_ff808081736bb19d017451a86dc00f2c (fen : Nat) :
    fine_ff808081736bb19d017451a86dc00f2c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808081736bb19d017451a86dc00f2c 499999, fine_ff808081736bb19d017451a86dc00f2c 500000, fine_ff808081736bb19d017451a86dc00f2c 5000000, fine_ff808081736bb19d017451a86dc00f2c 5000001) =
    (false, true, true, false) := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第二十一条　业主委员会应当自任期届满之日起十日内，将其保管的印章、有关凭证、档案等资料以及其他属于全体业主共有的财物，移交新一届业主委员会。业主委员会不移交的，物业所在地街道办事处或者乡（镇）人民政府应当责令其限期移交，必要时公安机关给予协助。
期限余量 · 「自任期届满之日起十日内」
-/
def left_ff80818190734f1d0191360341b52dd6 := remaining .day 10
theorem rule_ff80818190734f1d0191360341b52dd6 (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0191360341b52dd6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818190734f1d0191360341b52dd6 .day 9, left_ff80818190734f1d0191360341b52dd6 .day 10, left_ff80818190734f1d0191360341b52dd6 .day 11, left_ff80818190734f1d0191360341b52dd6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文
第十六条　电动自行车所有人应当自购买之日起三十日内，向居住地所在辖区公安机关交通管理部门申请办理登记上牌手续。
本条例施行前购置的符合国家标准的电动自行车，应当在本条例施行之日起三个月内提出登记申请。
本条例施行前购置的不符合国家标准的电动自行车，实行限期退出过渡制度，具体过渡时限由市人民政府规定。
期限余量 · 「自行车所有人应当自购买之日起三十日内」
-/
def left_ff8081818f19d3bc018f93ed62a77176 := remaining .day 30
theorem rule_ff8081818f19d3bc018f93ed62a77176 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f93ed62a77176 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d3bc018f93ed62a77176 .day 29, left_ff8081818f19d3bc018f93ed62a77176 .day 30, left_ff8081818f19d3bc018f93ed62a77176 .day 31, left_ff8081818f19d3bc018f93ed62a77176 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文
第二十六条　违反本条例规定，电梯维护保养单位未按照法律、法规以及安全技术规范的要求，进行电梯维护保养的，由市、县（区）人民政府市场监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f0931019305a9cde97860 := inBand 1000000 10000000
theorem rule_ff808181927f0931019305a9cde97860 (fen : Nat) :
    fine_ff808181927f0931019305a9cde97860 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f0931019305a9cde97860 999999, fine_ff808181927f0931019305a9cde97860 1000000, fine_ff808181927f0931019305a9cde97860 10000000, fine_ff808181927f0931019305a9cde97860 10000001) =
    (false, true, true, false) := by decide

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文
第二十七条　违反本条例规定，在旧址、遗址、故居、旧居上刻划、涂抹，或者擅自设置、刻划、涂抹、损毁、移动、拆除红色文化资源保护标志的，由公安机关给予警告，可以并处一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff8081817f420ac8017f4e7cd79d6b46 := inBand 10000 20000
theorem rule_ff8081817f420ac8017f4e7cd79d6b46 (fen : Nat) :
    fine_ff8081817f420ac8017f4e7cd79d6b46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081817f420ac8017f4e7cd79d6b46 9999, fine_ff8081817f420ac8017f4e7cd79d6b46 10000, fine_ff8081817f420ac8017f4e7cd79d6b46 20000, fine_ff8081817f420ac8017f4e7cd79d6b46 20001) =
    (false, true, true, false) := by decide

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文
第四十五条　占用道路从事经营、摆摊设点等与道路交通无关活动的，由道路主管部门责令停止违法行为，并恢复原状；拒不停止违法行为或者恢复原状的，处以一百元以上五百元以下罚款。
有前款行为，影响道路交通安全的，公安机关交通管理部门可以责令停止违法行为，迅速恢复交通。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5ba6200715a0163eda6dafb6dd5 := inBand 10000 50000
theorem rule_2c90e5ba6200715a0163eda6dafb6dd5 (fen : Nat) :
    fine_2c90e5ba6200715a0163eda6dafb6dd5 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5ba6200715a0163eda6dafb6dd5 9999, fine_2c90e5ba6200715a0163eda6dafb6dd5 10000, fine_2c90e5ba6200715a0163eda6dafb6dd5 50000, fine_2c90e5ba6200715a0163eda6dafb6dd5 50001) =
    (false, true, true, false) := by decide

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文
第十六条　违反本规定，森林、草原、林地及其边缘内的有关单位或者个人拒绝接受森林防火检查，或者接到森林火灾隐患整改通知书逾期不消除火灾隐患的，由市、县（区）人民政府林业主管部门责令改正，给予警告，对个人并处五百元以上二千元以下罚款，对单位并处六千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819c46f9bb019cbbdf0a152da4 := inBand 50000 200000
theorem rule_ff8081819c46f9bb019cbbdf0a152da4 (fen : Nat) :
    fine_ff8081819c46f9bb019cbbdf0a152da4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819c46f9bb019cbbdf0a152da4 49999, fine_ff8081819c46f9bb019cbbdf0a152da4 50000, fine_ff8081819c46f9bb019cbbdf0a152da4 200000, fine_ff8081819c46f9bb019cbbdf0a152da4 200001) =
    (false, true, true, false) := by decide

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文
第三十五条　热源企业、供热企业有下列行为之一，由市、县（区）人民政府[供热行政主管部门]{.mark}给予警告，责令限期改正，逾期未改正的，处以相应罚款；造成损失的，依法承担赔偿责任：
1.  未能按照合同约定提供足够的热量，造成热用户室内温度不达标准的，处五万元以上十万元以下的罚款；
2.  供热设施发生故障时，未及时组织抢修、恢复供热的，处一万元以上五万元以下的罚款；
3.  未履行对供热设施进行定期检查、维修、养护、更新、改造的义务，造成供热事故的，处三万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808174681d4a01747b0bb12d136e := inBand 1000000 5000000
theorem rule_ff80808174681d4a01747b0bb12d136e (fen : Nat) :
    fine_ff80808174681d4a01747b0bb12d136e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808174681d4a01747b0bb12d136e 999999, fine_ff80808174681d4a01747b0bb12d136e 1000000, fine_ff80808174681d4a01747b0bb12d136e 5000000, fine_ff80808174681d4a01747b0bb12d136e 5000001) =
    (false, true, true, false) := by decide

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文
第十六条　违反本规定，从事犬只经营、诊疗等活动的单位和个人拒不履行报告义务的，由农业农村部门责令改正；拒不改正的，对单位处一千元以上一万元以下的罚款，对个人可以处五百元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff80808177e75f880177fc4a3e88160a := inBand 100000 1000000
theorem rule_ff80808177e75f880177fc4a3e88160a (fen : Nat) :
    fine_ff80808177e75f880177fc4a3e88160a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80808177e75f880177fc4a3e88160a 99999, fine_ff80808177e75f880177fc4a3e88160a 100000, fine_ff80808177e75f880177fc4a3e88160a 1000000, fine_ff80808177e75f880177fc4a3e88160a 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
