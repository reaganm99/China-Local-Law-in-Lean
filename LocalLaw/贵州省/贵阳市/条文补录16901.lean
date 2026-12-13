import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第二十八条（节选）　本办法有关名词的含义为：（一）公园：是指公益性城市基础设施，是改善生态环境的公共绿地，是供公众游览、休息、观赏的场所，包括综合公园、专类公园、森林公园等；（二）绿化广场：是指经过绿化、亮化、美化，配置一定公共设施，免费向公众开放的公共绿地。
按共同前提逐项核对前两项归属
-/
def check_6ed1ba1ef240_28 : Rule :=
  ⟨"本办法有关名词的含义为", .member, "公园：是指公益性城市基础设施，是改善生态环境的公共绿地，是供公众游览、休息、观赏的场所，包括综合公园、专类公园、森林公园等", "绿化广场：是指经过绿化、亮化、美化，配置一定公共设施，免费向公众开放的公共绿地"⟩
theorem rule_6ed1ba1ef240_28 (e : Evidence) (i : Position) :
    review check_6ed1ba1ef240_28 e i = .listed ↔
    e.applies check_6ed1ba1ef240_28 i (words check_6ed1ba1ef240_28 i) = .yes ∧
    e.fact check_6ed1ba1ef240_28 i (words check_6ed1ba1ef240_28 i) = .yes :=
  positive_iff check_6ed1ba1ef240_28 e i
example : tests check_6ed1ba1ef240_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二十三条（节选）　建设单位申请办理建设用地规划许可证，应当向城乡规划主管部门提交下列材料：（一）以划拨方式取得国有土地使用权的建设项目：１.建设用地规划许可证申请书；２.建设项目选址意见书以及1∶500至1∶2000现状地形图；３.城乡规划主管部门提供的规划条件；４.土地主管部门的建设项目用地预审批复的文件；５.建设项目有效批复、核准、备案文件；６.根据建设项目的特殊性需提供的其他相关材料。（二）以出让方式取得国有土地使用权的建设项目：１.建设用地规划许可证申请书；２.国有土地使用权出让合同（包括成交确认书）以及1∶500至1∶2000勘测定界图；３.取得地块的现状地形图；４.根据建设项目的特殊性需提供的其他相关材料。
按共同前提逐项核对前两项归属
-/
def check_134f0ac6503e_23 : Rule :=
  ⟨"建设单位申请办理建设用地规划许可证，应当向城乡规划主管部门提交下列材料", .member, "以划拨方式取得国有土地使用权的建设项目：１.建设用地规划许可证申请书；２.建设项目选址意见书以及1∶500至1∶2000现状地形图；３.城乡规划主管部门提供的规划条件；４.土地主管部门的建设项目用地预审批复的文件；５.建设项目有效批复、核准、备案文件；６.根据建设项目的特殊性需提供的其他相关材料", "以出让方式取得国有土地使用权的建设项目：１.建设用地规划许可证申请书；２.国有土地使用权出让合同（包括成交确认书）以及1∶500至1∶2000勘测定界图；３.取得地块的现状地形图；４.根据建设项目的特殊性需提供的其他相关材料"⟩
theorem rule_134f0ac6503e_23 (e : Evidence) (i : Position) :
    review check_134f0ac6503e_23 e i = .listed ↔
    e.applies check_134f0ac6503e_23 i (words check_134f0ac6503e_23 i) = .yes ∧
    e.fact check_134f0ac6503e_23 i (words check_134f0ac6503e_23 i) = .yes :=
  positive_iff check_134f0ac6503e_23 e i
example : tests check_134f0ac6503e_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第十九条（节选）　乡（镇）人民政府、街道办事处负责本辖区社区戒毒康复工作，履行下列职责：（一）制定工作计划;（二）办理社区戒毒康复人员报到、接回手续，并且与其签订社区戒毒、社区康复协议;
按共同前提逐项核对前两项归属
-/
def check_454554ce01c4_19 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处负责本辖区社区戒毒康复工作，履行下列职责", .member, "制定工作计划", "办理社区戒毒康复人员报到、接回手续，并且与其签订社区戒毒、社区康复协议"⟩
theorem rule_454554ce01c4_19 (e : Evidence) (i : Position) :
    review check_454554ce01c4_19 e i = .listed ↔
    e.applies check_454554ce01c4_19 i (words check_454554ce01c4_19 i) = .yes ∧
    e.fact check_454554ce01c4_19 i (words check_454554ce01c4_19 i) = .yes :=
  positive_iff check_454554ce01c4_19 e i
example : tests check_454554ce01c4_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第二十七条（节选）　根据社区戒毒康复人员情况，成立由禁毒专职工作人员、社区民警、村（居）委会委员、网格工作人员、社区医务人员、禁毒社会工作者、文体工作者、禁毒志愿者和社区戒毒康复人员家属或者其他监护人以及所在单位代表等组成的社区戒毒康复工作小组，采取下列措施对社区戒毒康复人员实施一对一管理、帮教：（一）建立社区戒毒康复人员档案;（二）制定、实施帮教计划;
按共同前提逐项核对前两项归属
-/
def check_454554ce01c4_27 : Rule :=
  ⟨"根据社区戒毒康复人员情况，成立由禁毒专职工作人员、社区民警、村（居）委会委员、网格工作人员、社区医务人员、禁毒社会工作者、文体工作者、禁毒志愿者和社区戒毒康复人员家属或者其他监护人以及所在单位代表等组成的社区戒毒康复工作小组，采取下列措施对社区戒毒康复人员实施一对一管理、帮教", .member, "建立社区戒毒康复人员档案", "制定、实施帮教计划"⟩
theorem rule_454554ce01c4_27 (e : Evidence) (i : Position) :
    review check_454554ce01c4_27 e i = .listed ↔
    e.applies check_454554ce01c4_27 i (words check_454554ce01c4_27 i) = .yes ∧
    e.fact check_454554ce01c4_27 i (words check_454554ce01c4_27 i) = .yes :=
  positive_iff check_454554ce01c4_27 e i
example : tests check_454554ce01c4_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十一条（节选）　社区戒毒康复人员在社区戒毒康复期间违反社区戒毒或者社区康复协议的，按照下列规定处理：（一）第一次违反的，由乡（镇）人民政府或者街道办事处劝诫；（二）第二次违反的，由公安派出所告诫。
按共同前提逐项核对前两项归属
-/
def check_454554ce01c4_31 : Rule :=
  ⟨"社区戒毒康复人员在社区戒毒康复期间违反社区戒毒或者社区康复协议的，按照下列规定处理", .member, "第一次违反的，由乡（镇）人民政府或者街道办事处劝诫", "第二次违反的，由公安派出所告诫"⟩
theorem rule_454554ce01c4_31 (e : Evidence) (i : Position) :
    review check_454554ce01c4_31 e i = .listed ↔
    e.applies check_454554ce01c4_31 i (words check_454554ce01c4_31 i) = .yes ∧
    e.fact check_454554ce01c4_31 i (words check_454554ce01c4_31 i) = .yes :=
  positive_iff check_454554ce01c4_31 e i
example : tests check_454554ce01c4_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第二十五条（节选）　道路交通安全设施维护管理，应当按照下列规定明确责任：（一）市辖各区城市道路范围内的，由市人民政府公安交通主管部门负责；（二）县（市）辖区城市道路范围内的，由所在地县级人民政府公安交通主管部门负责；
按共同前提逐项核对前两项归属
-/
def check_ff29260a9f8b_25 : Rule :=
  ⟨"道路交通安全设施维护管理，应当按照下列规定明确责任", .member, "市辖各区城市道路范围内的，由市人民政府公安交通主管部门负责", "县（市）辖区城市道路范围内的，由所在地县级人民政府公安交通主管部门负责"⟩
theorem rule_ff29260a9f8b_25 (e : Evidence) (i : Position) :
    review check_ff29260a9f8b_25 e i = .listed ↔
    e.applies check_ff29260a9f8b_25 i (words check_ff29260a9f8b_25 i) = .yes ∧
    e.fact check_ff29260a9f8b_25 i (words check_ff29260a9f8b_25 i) = .yes :=
  positive_iff check_ff29260a9f8b_25 e i
example : tests check_ff29260a9f8b_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三十四条（节选）　驾驶机动车遇有应急救援车、救护车、警车、工程救险车等执行紧急任务时，应当按照下列规定让行：（一）通过交叉路口时，等待执行紧急任务车辆通过后再通行；（二）与执行紧急任务的车辆在同一车道上时，变更到其他车道避让，其他车道上的车辆让行变更车道的车辆。
按共同前提逐项核对前两项归属
-/
def check_ff29260a9f8b_34 : Rule :=
  ⟨"驾驶机动车遇有应急救援车、救护车、警车、工程救险车等执行紧急任务时，应当按照下列规定让行", .member, "通过交叉路口时，等待执行紧急任务车辆通过后再通行", "与执行紧急任务的车辆在同一车道上时，变更到其他车道避让，其他车道上的车辆让行变更车道的车辆"⟩
theorem rule_ff29260a9f8b_34 (e : Evidence) (i : Position) :
    review check_ff29260a9f8b_34 e i = .listed ↔
    e.applies check_ff29260a9f8b_34 i (words check_ff29260a9f8b_34 i) = .yes ∧
    e.fact check_ff29260a9f8b_34 i (words check_ff29260a9f8b_34 i) = .yes :=
  positive_iff check_ff29260a9f8b_34 e i
example : tests check_ff29260a9f8b_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
