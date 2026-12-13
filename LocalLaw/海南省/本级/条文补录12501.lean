import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十二条（节选）　对拟撤销、终止、合并、拆迁的华侨捐赠项目，价值在人民币50万元以上不足300万元的，由所在地市、县、自治县人民政府侨务行政主管部门审核后，报同级人民政府批准；价值在人民币300万元以上的，由省侨务行政主管部门审核后，报省人民政府批准。
两处明示条件及对应事项核对
-/
def check_cd9f468901c0_12 : Rule :=
  ⟨"对拟撤销、终止、合并、拆迁的华侨捐赠项目，价值在人民币50万元以上不足300万元的", "由所在地市、县、自治县人民政府侨务行政主管部门审核后，报同级人民政府批准", "价值在人民币300万元以上的", "由省侨务行政主管部门审核后，报省人民政府批准", .independent⟩
theorem rule_cd9f468901c0_12 (e : Evidence) :
    ((review check_cd9f468901c0_12 e).1 = .refer check_cd9f468901c0_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cd9f468901c0_12.first = .yes) ∧
    ((review check_cd9f468901c0_12 e).2 = .refer check_cd9f468901c0_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cd9f468901c0_12.second = .yes ∧ additional check_cd9f468901c0_12 e = .yes) :=
  review_iff check_cd9f468901c0_12 e
set_option maxRecDepth 4096 in
example : tests check_cd9f468901c0_12 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二十八条（节选）　违反本规定第四条，流域内市、县、自治县出界断面水质不达标的，由省人民政府责令限期达标；逾期不达标的，对流域内市、县、自治县人民政府的主要负责人和分管负责人依法给予处分。
后续条件和初始情形分开核对
-/
def check_85a1932dad39_28 : Rule :=
  ⟨"违反本规定第四条，流域内市、县、自治县出界断面水质不达标的", "由省人民政府责令限期达标", "逾期不达标的", "对流域内市、县、自治县人民政府的主要负责人和分管负责人依法给予处分", .later⟩
theorem rule_85a1932dad39_28 (e : Evidence) :
    ((review check_85a1932dad39_28 e).1 = .refer check_85a1932dad39_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_85a1932dad39_28.first = .yes) ∧
    ((review check_85a1932dad39_28 e).2 = .refer check_85a1932dad39_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_85a1932dad39_28.second = .yes ∧ additional check_85a1932dad39_28 e = .yes) :=
  review_iff check_85a1932dad39_28 e
set_option maxRecDepth 4096 in
example : tests check_85a1932dad39_28 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十六条（节选）　县级以上人民政府重复划拨的土地，已经使用的，按照目前的使用情况确定土地使用权；还未使用的，按照最后一次决定确定土地使用权。
两处明示条件及对应事项核对
-/
def check_21ef2179a007_16 : Rule :=
  ⟨"县级以上人民政府重复划拨的土地，已经使用的", "按照目前的使用情况确定土地使用权", "还未使用的", "按照最后一次决定确定土地使用权", .independent⟩
theorem rule_21ef2179a007_16 (e : Evidence) :
    ((review check_21ef2179a007_16 e).1 = .refer check_21ef2179a007_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_21ef2179a007_16.first = .yes) ∧
    ((review check_21ef2179a007_16 e).2 = .refer check_21ef2179a007_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_21ef2179a007_16.second = .yes ∧ additional check_21ef2179a007_16 e = .yes) :=
  review_iff check_21ef2179a007_16 e
set_option maxRecDepth 4096 in
example : tests check_21ef2179a007_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第七条（节选）　事业单位及社会团体，属财政全额拨款的，其应缴纳的失业保险费从事业经费中列支；属财政差额拨款或者自收自支的，其应缴纳的失业保险费从经费中开支。
两处明示条件及对应事项核对
-/
def check_5be887f8ce9a_7 : Rule :=
  ⟨"事业单位及社会团体，属财政全额拨款的", "其应缴纳的失业保险费从事业经费中列支", "属财政差额拨款或者自收自支的", "其应缴纳的失业保险费从经费中开支", .independent⟩
theorem rule_5be887f8ce9a_7 (e : Evidence) :
    ((review check_5be887f8ce9a_7 e).1 = .refer check_5be887f8ce9a_7.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5be887f8ce9a_7.first = .yes) ∧
    ((review check_5be887f8ce9a_7 e).2 = .refer check_5be887f8ce9a_7.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5be887f8ce9a_7.second = .yes ∧ additional check_5be887f8ce9a_7 e = .yes) :=
  review_iff check_5be887f8ce9a_7 e
set_option maxRecDepth 4096 in
example : tests check_5be887f8ce9a_7 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第十九条（节选）　承包方实际使用土地的面积多于承包合同载明的土地面积的，多出部分由当事人双方协商补签承包合同，变更土地承包经营权证或林权证；协商不成的，按土地承包经营纠纷处理。
两处明示条件及对应事项核对
-/
def check_12f4262db827_19 : Rule :=
  ⟨"承包方实际使用土地的面积多于承包合同载明的土地面积的", "多出部分由当事人双方协商补签承包合同，变更土地承包经营权证或林权证", "协商不成的", "按土地承包经营纠纷处理", .independent⟩
theorem rule_12f4262db827_19 (e : Evidence) :
    ((review check_12f4262db827_19 e).1 = .refer check_12f4262db827_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_12f4262db827_19.first = .yes) ∧
    ((review check_12f4262db827_19 e).2 = .refer check_12f4262db827_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_12f4262db827_19.second = .yes ∧ additional check_12f4262db827_19 e = .yes) :=
  review_iff check_12f4262db827_19 e
set_option maxRecDepth 4096 in
example : tests check_12f4262db827_19 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第二十六条（节选）　土地承包经营权流转后，因国家重大政策调整导致合同内容显失公平的，经双方协商可以对合同的有关条款作相应的修改；协商不成的，按照土地承包经营纠纷处理。
两处明示条件及对应事项核对
-/
def check_12f4262db827_26 : Rule :=
  ⟨"土地承包经营权流转后，因国家重大政策调整导致合同内容显失公平的", "经双方协商可以对合同的有关条款作相应的修改", "协商不成的", "按照土地承包经营纠纷处理", .independent⟩
theorem rule_12f4262db827_26 (e : Evidence) :
    ((review check_12f4262db827_26 e).1 = .refer check_12f4262db827_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_12f4262db827_26.first = .yes) ∧
    ((review check_12f4262db827_26 e).2 = .refer check_12f4262db827_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_12f4262db827_26.second = .yes ∧ additional check_12f4262db827_26 e = .yes) :=
  review_iff check_12f4262db827_26 e
set_option maxRecDepth 4096 in
example : tests check_12f4262db827_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第二十条（节选）　国家机关及其他具有管理公共事务职能组织，学校、幼儿园及其他教育机构，公共服务单位，广播、电视、网站等媒体违反本办法规定未使用或者来规范使用国家通用语言文字的，由县级以上人民政府语言文字工作部门或者其他有关行政部门责令限期改正；逾期不改正的，予以通报批评。
后续条件和初始情形分开核对
-/
def check_93a2bf78f879_20 : Rule :=
  ⟨"国家机关及其他具有管理公共事务职能组织，学校、幼儿园及其他教育机构，公共服务单位，广播、电视、网站等媒体违反本办法规定未使用或者来规范使用国家通用语言文字的", "由县级以上人民政府语言文字工作部门或者其他有关行政部门责令限期改正", "逾期不改正的", "予以通报批评", .later⟩
theorem rule_93a2bf78f879_20 (e : Evidence) :
    ((review check_93a2bf78f879_20 e).1 = .refer check_93a2bf78f879_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_93a2bf78f879_20.first = .yes) ∧
    ((review check_93a2bf78f879_20 e).2 = .refer check_93a2bf78f879_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_93a2bf78f879_20.second = .yes ∧ additional check_93a2bf78f879_20 e = .yes) :=
  review_iff check_93a2bf78f879_20 e
set_option maxRecDepth 4096 in
example : tests check_93a2bf78f879_20 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第四十五条（节选）　村民委员会主任由于终止职务、罢免、辞职等原因空缺，或者中止职务的，其职务由选举时得票多的村民委员会副主任代行；村民委员会主任和副主任均空缺的，其职务由选举时得票多的村民委员会委员代行。
两处明示条件及对应事项核对
-/
def check_95be9d924bec_45 : Rule :=
  ⟨"村民委员会主任由于终止职务、罢免、辞职等原因空缺，或者中止职务的", "其职务由选举时得票多的村民委员会副主任代行", "村民委员会主任和副主任均空缺的", "其职务由选举时得票多的村民委员会委员代行", .independent⟩
theorem rule_95be9d924bec_45 (e : Evidence) :
    ((review check_95be9d924bec_45 e).1 = .refer check_95be9d924bec_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_95be9d924bec_45.first = .yes) ∧
    ((review check_95be9d924bec_45 e).2 = .refer check_95be9d924bec_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_95be9d924bec_45.second = .yes ∧ additional check_95be9d924bec_45 e = .yes) :=
  review_iff check_95be9d924bec_45 e
set_option maxRecDepth 4096 in
example : tests check_95be9d924bec_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
