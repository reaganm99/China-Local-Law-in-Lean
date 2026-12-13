import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十七条（节选）　省人民代表大会常务委员会决定任命、任命的人员，如果其所在单位机构加挂牌子或者名称改变而职权范围没有改变的，不重新办理任免手续；如果其所在单位机构撤销、合并以及不再作为省人民政府工作部门或者在任期内去世的，其职务自行终止，不再办理免职手续。
两处明示条件及对应事项核对
-/
def check_6b30b4b9e108_17 : Rule :=
  ⟨"省人民代表大会常务委员会决定任命、任命的人员，如果其所在单位机构加挂牌子或者名称改变而职权范围没有改变的", "不重新办理任免手续", "如果其所在单位机构撤销、合并以及不再作为省人民政府工作部门或者在任期内去世的", "其职务自行终止，不再办理免职手续", .independent⟩
theorem rule_6b30b4b9e108_17 (e : Evidence) :
    ((review check_6b30b4b9e108_17 e).1 = .refer check_6b30b4b9e108_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6b30b4b9e108_17.first = .yes) ∧
    ((review check_6b30b4b9e108_17 e).2 = .refer check_6b30b4b9e108_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6b30b4b9e108_17.second = .yes ∧ additional check_6b30b4b9e108_17 e = .yes) :=
  review_iff check_6b30b4b9e108_17 e
set_option maxRecDepth 4096 in
example : tests check_6b30b4b9e108_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第三十四条（节选）　违反本条例第十八条第一款规定，擅自拆除公共体育设施或者变更其功能、用途的，由同级人民政府体育主管部门或者上一级人民政府按照权限责令改正并通报批评；情节严重的，对直接负责的主管人员和其他责任人员，依法给予处分。
程度条件与前段情形分开核对
-/
def check_b53a8b4113ec_34 : Rule :=
  ⟨"违反本条例第十八条第一款规定，擅自拆除公共体育设施或者变更其功能、用途的", "由同级人民政府体育主管部门或者上一级人民政府按照权限责令改正并通报批评", "情节严重的", "对直接负责的主管人员和其他责任人员，依法给予处分", .degree⟩
theorem rule_b53a8b4113ec_34 (e : Evidence) :
    ((review check_b53a8b4113ec_34 e).1 = .refer check_b53a8b4113ec_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b53a8b4113ec_34.first = .yes) ∧
    ((review check_b53a8b4113ec_34 e).2 = .refer check_b53a8b4113ec_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b53a8b4113ec_34.second = .yes ∧ additional check_b53a8b4113ec_34 e = .yes) :=
  review_iff check_b53a8b4113ec_34 e
set_option maxRecDepth 4096 in
example : tests check_b53a8b4113ec_34 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十一条（节选）　受质询机关在人民代表大会常务委员会会议上答复质询案，提质询案的常务委员会组成人员过半数不满意的，由受质询机关重新作出答复；受质询机关在专门委员会会议上答复质询案，专门委员会组成人员过半数不满意的，经主任会议决定，由受质询机关重新作出答复。
两处明示条件及对应事项核对
-/
def check_937e2cef25da_51 : Rule :=
  ⟨"受质询机关在人民代表大会常务委员会会议上答复质询案，提质询案的常务委员会组成人员过半数不满意的", "由受质询机关重新作出答复", "受质询机关在专门委员会会议上答复质询案，专门委员会组成人员过半数不满意的", "经主任会议决定，由受质询机关重新作出答复", .independent⟩
theorem rule_937e2cef25da_51 (e : Evidence) :
    ((review check_937e2cef25da_51 e).1 = .refer check_937e2cef25da_51.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_937e2cef25da_51.first = .yes) ∧
    ((review check_937e2cef25da_51 e).2 = .refer check_937e2cef25da_51.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_937e2cef25da_51.second = .yes ∧ additional check_937e2cef25da_51 e = .yes) :=
  review_iff check_937e2cef25da_51 e
set_option maxRecDepth 4096 in
example : tests check_937e2cef25da_51 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第十九条（节选）　违反本条例第九条规定，乡、镇、村非居民住宅建设使用蔬菜基地，没有征求所在地的市、县人民政府蔬菜、农业行政管理部门意见的，由市、县人民政府给予警告，责令改正；没有补足菜地面积的，责令限期补足。
两处明示条件及对应事项核对
-/
def check_5265bac1856e_19 : Rule :=
  ⟨"违反本条例第九条规定，乡、镇、村非居民住宅建设使用蔬菜基地，没有征求所在地的市、县人民政府蔬菜、农业行政管理部门意见的", "由市、县人民政府给予警告，责令改正", "没有补足菜地面积的", "责令限期补足", .independent⟩
theorem rule_5265bac1856e_19 (e : Evidence) :
    ((review check_5265bac1856e_19 e).1 = .refer check_5265bac1856e_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5265bac1856e_19.first = .yes) ∧
    ((review check_5265bac1856e_19 e).2 = .refer check_5265bac1856e_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5265bac1856e_19.second = .yes ∧ additional check_5265bac1856e_19 e = .yes) :=
  review_iff check_5265bac1856e_19 e
set_option maxRecDepth 4096 in
example : tests check_5265bac1856e_19 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四十一条（节选）　工程建设项目招标不符合本办法第十五条规定的，有关行政监督部门在审查备案过程中应当责令改正；拒不改正的，责令停止招标活动。
后续条件和初始情形分开核对
-/
def check_4067b4996b07_41 : Rule :=
  ⟨"工程建设项目招标不符合本办法第十五条规定的", "有关行政监督部门在审查备案过程中应当责令改正", "拒不改正的", "责令停止招标活动", .later⟩
theorem rule_4067b4996b07_41 (e : Evidence) :
    ((review check_4067b4996b07_41 e).1 = .refer check_4067b4996b07_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4067b4996b07_41.first = .yes) ∧
    ((review check_4067b4996b07_41 e).2 = .refer check_4067b4996b07_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4067b4996b07_41.second = .yes ∧ additional check_4067b4996b07_41 e = .yes) :=
  review_iff check_4067b4996b07_41 e
set_option maxRecDepth 4096 in
example : tests check_4067b4996b07_41 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第二十三条（节选）　被督导单位及其有关人员违反本条例第十七条、第十九条第一款规定的，由教育督导机构给予警告或者通报批评；情节严重的，由县级以上人民政府或者有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_af5d1b19f8e4_23 : Rule :=
  ⟨"被督导单位及其有关人员违反本条例第十七条、第十九条第一款规定的", "由教育督导机构给予警告或者通报批评", "情节严重的", "由县级以上人民政府或者有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_af5d1b19f8e4_23 (e : Evidence) :
    ((review check_af5d1b19f8e4_23 e).1 = .refer check_af5d1b19f8e4_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_af5d1b19f8e4_23.first = .yes) ∧
    ((review check_af5d1b19f8e4_23 e).2 = .refer check_af5d1b19f8e4_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_af5d1b19f8e4_23.second = .yes ∧ additional check_af5d1b19f8e4_23 e = .yes) :=
  review_iff check_af5d1b19f8e4_23 e
set_option maxRecDepth 4096 in
example : tests check_af5d1b19f8e4_23 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
