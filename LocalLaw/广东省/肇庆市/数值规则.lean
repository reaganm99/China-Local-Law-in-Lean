import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文
第三十一条　市、县（市、区）人民政府重大行政决策事项与企业生产经营密切相关，可能对企业切身利益或者权利义务产生重大影响的，除依法需要保密外，应当在决策前充分听取相关企业和行业协会、商会的意见，通过政府门户网站、网上政务平台等载体公开征求社会意见，并依法进行合法性审查、公平竞争审查等专项审查。
本市制定的涉及市场主体权利义务的地方性法规、规章、行政规范性文件和政策措施，应当自印发之日起十个工作日内依法予以公开发布，并通过多种途径和方式加强宣传解读。
涉及市场主体权利义务的政策应当保持连续性和相对稳定性。因形势变化或者公共利益需要调整的，应当结合实际设置合理过渡期，为市场主体预留必要的适应调整时间。
期限余量 · 「自印发之日起十个工作日内」
-/
def left_ff808181927f0e7b01965c91b766785e := remaining .workday 10
theorem rule_ff808181927f0e7b01965c91b766785e (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01965c91b766785e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f0e7b01965c91b766785e .workday 9, left_ff808181927f0e7b01965c91b766785e .workday 10, left_ff808181927f0e7b01965c91b766785e .workday 11, left_ff808181927f0e7b01965c91b766785e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文
第十六条　在遭遇自然灾害或者突发性事件等危及电力设施安全的紧急情况时，供电设施所有人、管理人可以先行采取紧急措施，防止危害供电设施安全的事故发生或者最大程度减轻事故的危害；采取紧急措施后，应当及时告知有关部门和利害关系人，并在五个工作日内依法补办相关手续。
期限余量 · 「五个工作日内」
-/
def left_ff80818182ee3ce70182f2c2042c0e5c := remaining .workday 5
theorem rule_ff80818182ee3ce70182f2c2042c0e5c (used : Nat) :
    (∃ r : Int, left_ff80818182ee3ce70182f2c2042c0e5c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818182ee3ce70182f2c2042c0e5c .workday 4, left_ff80818182ee3ce70182f2c2042c0e5c .workday 5, left_ff80818182ee3ce70182f2c2042c0e5c .workday 6, left_ff80818182ee3ce70182f2c2042c0e5c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文
第十一条　建设单位应当在新建住宅区配套建设养老服务设施竣工验收合格后一个月内，向所在地的乡镇人民政府、街道办事处无偿移交养老服务设施、档案资料。
接收养老服务设施的乡镇人民政府、街道办事处应当现场核实设施建设情况，与建设单位签订设施移交接收协议，并在接管设施后申请办理产权登记。乡镇人民政府、街道办事处应当在接收后十五个工作日内，将移交信息报送所在地县（市、区）人民政府民政部门。
期限余量 · 「十五个工作日内」
-/
def left_ff80818191d62db001921ce284495380 := remaining .workday 15
theorem rule_ff80818191d62db001921ce284495380 (used : Nat) :
    (∃ r : Int, left_ff80818191d62db001921ce284495380 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818191d62db001921ce284495380 .workday 14, left_ff80818191d62db001921ce284495380 .workday 15, left_ff80818191d62db001921ce284495380 .workday 16, left_ff80818191d62db001921ce284495380 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文
第十五条　农村村民住房建设应当依法取得乡村建设规划许可证和农村宅基地批准书；涉及占用农用地和未利用地的，依法办理报批手续。
经批准用地建房的村民在正式开工前，应当向乡镇人民政府申请现场验线，乡镇人民政府应当在接到申请后5个工作日内组织人员到现场验线，不按时组织人员到现场验线的，村民可以正常开工。
期限余量 · 「5个工作日内」
-/
def left_ff80818199e72aa4019a7604ab9f1027 := remaining .workday 5
theorem rule_ff80818199e72aa4019a7604ab9f1027 (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a7604ab9f1027 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818199e72aa4019a7604ab9f1027 .workday 4, left_ff80818199e72aa4019a7604ab9f1027 .workday 5, left_ff80818199e72aa4019a7604ab9f1027 .workday 6, left_ff80818199e72aa4019a7604ab9f1027 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文
第四十二条　违反环境卫生管理的行为，按下列规定予以处罚：
（一）违反本条例第三十四条第（一）项、第（二）项规定，随地吐痰、便溺，乱丢口香糖、果皮、纸屑、烟蒂、饮料瓶罐等废弃物的，责令改正，对个人处一百元以上五百元以下罚款；违反第（三）项规定，在省人民政府划定的城市区域内，露天焚烧秸秆、落叶等，责令改正，并可以处五百元以上二千元以下的罚款。
（二）违反本条例第三十五条第一款规定，在城市市区内饲养家禽家畜影响周围环境卫生的，责令其限期处理或者予以没收，处五十元以上二百元以下罚款。违反第三款规定，未即时清理动物的粪便等排泄物，污染市容环境卫生的，责令改正，清除污物，处五十元以上二百元以下罚款。
（三）违反本条例第三十六条规定，收购、存储废旧物品未采取措施导致废旧物品向外散落，未采取围挡、遮盖等有效措施影响周围环境的，责令改正，拒不改正的，处五百元以上二千元以下罚款。
（四）违反本条例第三十七条规定，在集贸市场和其他商品交易市场内乱扔垃圾、积存污渍污水严重、乱堆放杂物，影响环境卫生整洁的，责令改正，拒不改正的，对市场的开办者、经营管理者处一千元以上五千元以下罚款。
（五）违反本条例第三十九条规定，没有将厕所粪便排入化粪池再进入城区污水系统，或者没有倾倒在指定场所的容器内，没有将清掏的粪便运至指定地点处置，或者未及时疏通、清除化粪池的，责令限期改正、采取补救措施，拒不改正的，可以处五百元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181842c261c0184365e7a091c66 := inBand 100000 500000
theorem rule_ff808181842c261c0184365e7a091c66 (fen : Nat) :
    fine_ff808181842c261c0184365e7a091c66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181842c261c0184365e7a091c66 99999, fine_ff808181842c261c0184365e7a091c66 100000, fine_ff808181842c261c0184365e7a091c66 500000, fine_ff808181842c261c0184365e7a091c66 500001) =
    (false, true, true, false) := by decide

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文
第四十二条　违反本条例第十三条规定，城市生活垃圾分类管理责任人未履行管理责任的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181a1cf065401a2067d7e6e4966 := inBand 100000 1000000
theorem rule_ff808181a1cf065401a2067d7e6e4966 (fen : Nat) :
    fine_ff808181a1cf065401a2067d7e6e4966 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a1cf065401a2067d7e6e4966 99999, fine_ff808181a1cf065401a2067d7e6e4966 100000, fine_ff808181a1cf065401a2067d7e6e4966 1000000, fine_ff808181a1cf065401a2067d7e6e4966 1000001) =
    (false, true, true, false) := by decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文
第三十二条　违反本条例第十二条规定，施工单位拒不执行停止工地土石方作业或者建（构）筑物拆除施工等应急措施的，由负有扬尘污染防治监督管理职责的行政主管部门按照职责分工，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181a1cf000801a20687a1d77a42 := inBand 1000000 10000000
theorem rule_ff808181a1cf000801a20687a1d77a42 (fen : Nat) :
    fine_ff808181a1cf000801a20687a1d77a42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1cf000801a20687a1d77a42 999999, fine_ff808181a1cf000801a20687a1d77a42 1000000, fine_ff808181a1cf000801a20687a1d77a42 10000000, fine_ff808181a1cf000801a20687a1d77a42 10000001) =
    (false, true, true, false) := by decide

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文
第三十四条　违反本条例第二十九条第（十一）项规定，擅自捕捞水生动物的，由城市管理和综合执法行政主管部门责令停止违法行为，拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff80808177e75f880178435f2d625ec6 := inBand 5000 50000
theorem rule_ff80808177e75f880178435f2d625ec6 (fen : Nat) :
    fine_ff80808177e75f880178435f2d625ec6 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff80808177e75f880178435f2d625ec6 4999, fine_ff80808177e75f880178435f2d625ec6 5000, fine_ff80808177e75f880178435f2d625ec6 50000, fine_ff80808177e75f880178435f2d625ec6 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
