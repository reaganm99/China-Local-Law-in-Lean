import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第七十条（节选）　违反本条例第四十六条第一款规定，建设单位未将防治扬尘污染的费用列入工程造价的，由住房城乡建设、交通运输、水行政等扬尘监督管理部门按照职责分工限期改正；拒不改正的，责令停工整治。
后续条件和初始情形分开核对
-/
def check_770015c23e98_70 : Rule :=
  ⟨"违反本条例第四十六条第一款规定，建设单位未将防治扬尘污染的费用列入工程造价的", "由住房城乡建设、交通运输、水行政等扬尘监督管理部门按照职责分工限期改正", "拒不改正的", "责令停工整治", .later⟩
theorem rule_770015c23e98_70 (e : Evidence) :
    ((review check_770015c23e98_70 e).1 = .refer check_770015c23e98_70.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_770015c23e98_70.first = .yes) ∧
    ((review check_770015c23e98_70 e).2 = .refer check_770015c23e98_70.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_770015c23e98_70.second = .yes ∧ additional check_770015c23e98_70 e = .yes) :=
  review_iff check_770015c23e98_70 e
set_option maxRecDepth 4096 in
example : tests check_770015c23e98_70 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十二条（节选）　国家出资的，由国家委托勘查的单位为探矿权申请人；合资、合作勘查矿产资源的，由合同约定探矿权申请人。
两处明示条件及对应事项核对
-/
def check_82a48a07c49f_12 : Rule :=
  ⟨"国家出资的", "由国家委托勘查的单位为探矿权申请人", "合资、合作勘查矿产资源的", "由合同约定探矿权申请人", .independent⟩
theorem rule_82a48a07c49f_12 (e : Evidence) :
    ((review check_82a48a07c49f_12 e).1 = .refer check_82a48a07c49f_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_82a48a07c49f_12.first = .yes) ∧
    ((review check_82a48a07c49f_12 e).2 = .refer check_82a48a07c49f_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_82a48a07c49f_12.second = .yes ∧ additional check_82a48a07c49f_12 e = .yes) :=
  review_iff check_82a48a07c49f_12 e
set_option maxRecDepth 4096 in
example : tests check_82a48a07c49f_12 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十九条（节选）　所需费用，退休前已参加工伤保险的，由工伤保险基金支付；退休前未参加工伤保险的，由原用人单位支付。
两处明示条件及对应事项核对
-/
def check_8c347c7af640_39 : Rule :=
  ⟨"所需费用，退休前已参加工伤保险的", "由工伤保险基金支付", "退休前未参加工伤保险的", "由原用人单位支付", .independent⟩
theorem rule_8c347c7af640_39 (e : Evidence) :
    ((review check_8c347c7af640_39 e).1 = .refer check_8c347c7af640_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8c347c7af640_39.first = .yes) ∧
    ((review check_8c347c7af640_39 e).2 = .refer check_8c347c7af640_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8c347c7af640_39.second = .yes ∧ additional check_8c347c7af640_39 e = .yes) :=
  review_iff check_8c347c7af640_39 e
set_option maxRecDepth 4096 in
example : tests check_8c347c7af640_39 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第四十一条（节选）　责任明确的，鉴定费用由责任方承担；无法明确责任的，由双方共同承担。
两处明示条件及对应事项核对
-/
def check_c45a9b0f604d_41 : Rule :=
  ⟨"责任明确的", "鉴定费用由责任方承担", "无法明确责任的", "由双方共同承担", .independent⟩
theorem rule_c45a9b0f604d_41 (e : Evidence) :
    ((review check_c45a9b0f604d_41 e).1 = .refer check_c45a9b0f604d_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c45a9b0f604d_41.first = .yes) ∧
    ((review check_c45a9b0f604d_41 e).2 = .refer check_c45a9b0f604d_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c45a9b0f604d_41.second = .yes ∧ additional check_c45a9b0f604d_41 e = .yes) :=
  review_iff check_c45a9b0f604d_41 e
set_option maxRecDepth 4096 in
example : tests check_c45a9b0f604d_41 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第四十五条（节选）　违反本条例第二十九条第一款规定，工业企业超过单位产品能耗限额标准用能的，由发展改革部门会同有关部门，对超限额产品生产用电实施惩罚性电价，并责令限期治理；逾期不治理或者未达到治理要求的，由发展改革部门报请本级人民政府按照国务院规定的权限责令停业整顿或者关闭。
后续条件和初始情形分开核对
-/
def check_2c3736ee30c7_45 : Rule :=
  ⟨"违反本条例第二十九条第一款规定，工业企业超过单位产品能耗限额标准用能的", "由发展改革部门会同有关部门，对超限额产品生产用电实施惩罚性电价，并责令限期治理", "逾期不治理或者未达到治理要求的", "由发展改革部门报请本级人民政府按照国务院规定的权限责令停业整顿或者关闭", .later⟩
theorem rule_2c3736ee30c7_45 (e : Evidence) :
    ((review check_2c3736ee30c7_45 e).1 = .refer check_2c3736ee30c7_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2c3736ee30c7_45.first = .yes) ∧
    ((review check_2c3736ee30c7_45 e).2 = .refer check_2c3736ee30c7_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2c3736ee30c7_45.second = .yes ∧ additional check_2c3736ee30c7_45 e = .yes) :=
  review_iff check_2c3736ee30c7_45 e
set_option maxRecDepth 4096 in
example : tests check_2c3736ee30c7_45 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第四十七条（节选）　违反本条例第十九条、第三十条规定，在申报非物质文化遗产代表性项目、代表性传承人过程中弄虚作假的，由县级以上人民政府文化主管部门给予警告；被列入非物质文化遗产代表性项目名录或者取得代表性传承人资格的，由县级以上人民政府文化主管部门予以撤销，并责令返还扶持经费。
两处明示条件及对应事项核对
-/
def check_29e69fa4323d_47 : Rule :=
  ⟨"违反本条例第十九条、第三十条规定，在申报非物质文化遗产代表性项目、代表性传承人过程中弄虚作假的", "由县级以上人民政府文化主管部门给予警告", "被列入非物质文化遗产代表性项目名录或者取得代表性传承人资格的", "由县级以上人民政府文化主管部门予以撤销，并责令返还扶持经费", .independent⟩
theorem rule_29e69fa4323d_47 (e : Evidence) :
    ((review check_29e69fa4323d_47 e).1 = .refer check_29e69fa4323d_47.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_29e69fa4323d_47.first = .yes) ∧
    ((review check_29e69fa4323d_47 e).2 = .refer check_29e69fa4323d_47.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_29e69fa4323d_47.second = .yes ∧ additional check_29e69fa4323d_47 e = .yes) :=
  review_iff check_29e69fa4323d_47 e
set_option maxRecDepth 4096 in
example : tests check_29e69fa4323d_47 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第五十四条（节选）　违反本条例规定，不履行帮扶义务的，责令限期改正；情节严重的，对相关责任人依法给予处分。
程度条件与前段情形分开核对
-/
def check_55b46a71c163_54 : Rule :=
  ⟨"违反本条例规定，不履行帮扶义务的", "责令限期改正", "情节严重的", "对相关责任人依法给予处分", .degree⟩
theorem rule_55b46a71c163_54 (e : Evidence) :
    ((review check_55b46a71c163_54 e).1 = .refer check_55b46a71c163_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_55b46a71c163_54.first = .yes) ∧
    ((review check_55b46a71c163_54 e).2 = .refer check_55b46a71c163_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_55b46a71c163_54.second = .yes ∧ additional check_55b46a71c163_54 e = .yes) :=
  review_iff check_55b46a71c163_54 e
set_option maxRecDepth 4096 in
example : tests check_55b46a71c163_54 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
