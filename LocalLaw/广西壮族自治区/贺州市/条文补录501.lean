import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第十四条（节选）　市、县人民政府确定并公布历史建筑名单后，住房城乡建设主管部门应当编制历史建筑保护名录。
阶段义务
-/
def check_cea88217bc4f_14 : Clause := .duty "市、县人民政府确定并公布历史建筑名单后" "住房城乡建设主管部门" "编制历史建筑保护名录"
theorem rule_cea88217bc4f_14 (f : Key → Fact) :
    evaluate check_cea88217bc4f_14 f = .opposed ↔ Opposed check_cea88217bc4f_14 f :=
  opposed_iff _ _
example : probes check_cea88217bc4f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第三十九条（节选）　市、县（区）人民政府依法征收土地以及房屋前，应当对拟征收地块的历史建筑情况进行普查核实。
阶段义务
-/
def check_cea88217bc4f_39 : Clause := .duty "市、县（区）人民政府依法征收土地以及房屋前" "" "对拟征收地块的历史建筑情况进行普查核实"
theorem rule_cea88217bc4f_39 (f : Key → Fact) :
    evaluate check_cea88217bc4f_39 f = .opposed ↔ Opposed check_cea88217bc4f_39 f :=
  opposed_iff _ _
example : probes check_cea88217bc4f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第十七条（节选）　城市管理主管部门在统筹编制地下管线年度建设计划时，应当征求地下管线行业主管部门以及管线单位的意见。
阶段义务
-/
def check_aff1c7d77bbf_17 : Clause := .duty "城市管理主管部门在统筹编制地下管线年度建设计划时" "" "征求地下管线行业主管部门以及管线单位的意见"
theorem rule_aff1c7d77bbf_17 (f : Key → Fact) :
    evaluate check_aff1c7d77bbf_17 f = .opposed ↔ Opposed check_aff1c7d77bbf_17 f :=
  opposed_iff _ _
example : probes check_aff1c7d77bbf_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第二十一条（节选）　地下管线工程施工前，地下管线工程建设单位应当依法向住房城乡建设主管部门申请办理建设工程施工许可手续。
阶段义务
-/
def check_aff1c7d77bbf_21 : Clause := .duty "地下管线工程施工前" "地下管线工程建设单位" "依法向住房城乡建设主管部门申请办理建设工程施工许可手续"
theorem rule_aff1c7d77bbf_21 (f : Key → Fact) :
    evaluate check_aff1c7d77bbf_21 f = .opposed ↔ Opposed check_aff1c7d77bbf_21 f :=
  opposed_iff _ _
example : probes check_aff1c7d77bbf_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第十七条（节选）　市规划行政主管部门对建设工程进行规划条件核实时，市城市绿化行政主管部门应当对附属绿化工程是否符合规划条件提出意见。
阶段义务
-/
def check_0905b5692c5c_17 : Clause := .duty "市规划行政主管部门对建设工程进行规划条件核实时" "市城市绿化行政主管部门" "对附属绿化工程是否符合规划条件提出意见"
theorem rule_0905b5692c5c_17 (f : Key → Fact) :
    evaluate check_0905b5692c5c_17 f = .opposed ↔ Opposed check_0905b5692c5c_17 f :=
  opposed_iff _ _
example : probes check_0905b5692c5c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第十条（节选）　未经许可，任何单位和个人不得设置。
批准或同意等前提
-/
def check_dbce7bd39cdd_10 : Clause := .ban "未经许可" "任何单位和个人" "设置"
theorem rule_dbce7bd39cdd_10 (f : Key → Fact) :
    evaluate check_dbce7bd39cdd_10 f = .opposed ↔ Opposed check_dbce7bd39cdd_10 f :=
  opposed_iff _ _
example : probes check_dbce7bd39cdd_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第十四条（节选）　在污染天气预警响应期间，市、县（区）人民政府应当暂停执行秸秆露天焚烧计划。
阶段义务
-/
def check_40c11a770837_14 : Clause := .duty "在污染天气预警响应期间" "市、县（区）人民政府" "暂停执行秸秆露天焚烧计划"
theorem rule_40c11a770837_14 (f : Key → Fact) :
    evaluate check_40c11a770837_14 f = .opposed ↔ Opposed check_40c11a770837_14 f :=
  opposed_iff _ _
example : probes check_40c11a770837_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第六十二条（节选）　法规案在提交市人民代表大会及其常务委员会会议表决前，应当先将法规案的有关书面材料报送自治区人民代表大会常务委员会征求意见。
阶段义务
-/
def check_89df44f09412_62 : Clause := .duty "法规案在提交市人民代表大会及其常务委员会会议表决前" "" "先将法规案的有关书面材料报送自治区人民代表大会常务委员会征求意见"
theorem rule_89df44f09412_62 (f : Key → Fact) :
    evaluate check_89df44f09412_62 f = .opposed ↔ Opposed check_89df44f09412_62 f :=
  opposed_iff _ _
example : probes check_89df44f09412_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
