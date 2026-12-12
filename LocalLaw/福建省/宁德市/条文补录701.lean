import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第十九条（节选）　任何单位和个人不得非法占用或者毁坏海岸防护设施、沿海防护林、红树林、滨海湿地和海岸自然现状。
普遍禁止
-/
def check_a22f20a4fa58_19 : Rule := ⟨.publicActors, "任何单位和个人", "非法占用或者毁坏海岸防护设施、沿海防护林、红树林、滨海湿地和海岸自然现状", true⟩
theorem rule_a22f20a4fa58_19 (xs : List Entry) :
    review check_a22f20a4fa58_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a22f20a4fa58_19 x :=
  witness _ _
example : tests check_a22f20a4fa58_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第二十二条（节选）　任何单位和个人不得擅自在城市建（构）筑物立面、市政环卫设施、桥梁、护栏、电（灯）杆、树木、路面、围挡及其他设施或者户外公共场所悬挂、张贴、刻画、涂写、喷涂、设置宣传品、标语。
普遍禁止
-/
def check_1afae8ff2aa6_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在城市建（构）筑物立面、市政环卫设施、桥梁、护栏、电（灯）杆、树木、路面、围挡及其他设施或者户外公共场所悬挂、张贴、刻画、涂写、喷涂、设置宣传品、标语", true⟩
theorem rule_1afae8ff2aa6_22 (xs : List Entry) :
    review check_1afae8ff2aa6_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1afae8ff2aa6_22 x :=
  witness _ _
example : tests check_1afae8ff2aa6_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好畲族文化保护工作。
乡镇和街道职责
-/
def check_d8a11a7b0d59_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好畲族文化保护工作", false⟩
theorem rule_d8a11a7b0d59_5 (xs : List Entry) :
    review check_d8a11a7b0d59_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8a11a7b0d59_5 x :=
  witness _ _
example : tests check_d8a11a7b0d59_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第四条（节选）　本市各级人民政府及有关部门、人民法院、人民检察院应当建立健全矛盾纠纷化解工作领导责任制，落实矛盾纠纷化解工作责任。
各级职责
-/
def check_cc412dd96e5b_4 : Rule := ⟨.localLevels, "本市各级人民政府及有关部门、人民法院、人民检察院", "建立健全矛盾纠纷化解工作领导责任制，落实矛盾纠纷化解工作责任", false⟩
theorem rule_cc412dd96e5b_4 (xs : List Entry) :
    review check_cc412dd96e5b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc412dd96e5b_4 x :=
  witness _ _
example : tests check_cc412dd96e5b_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第七条（节选）　本市各级人民政府及有关部门、人民法院、人民检察院应当将矛盾纠纷预防贯穿于重大决策、行政执法、司法活动等全过程，从源头上减少矛盾纠纷的产生。
各级职责
-/
def check_cc412dd96e5b_7 : Rule := ⟨.localLevels, "本市各级人民政府及有关部门、人民法院、人民检察院", "将矛盾纠纷预防贯穿于重大决策、行政执法、司法活动等全过程，从源头上减少矛盾纠纷的产生", false⟩
theorem rule_cc412dd96e5b_7 (xs : List Entry) :
    review check_cc412dd96e5b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc412dd96e5b_7 x :=
  witness _ _
example : tests check_cc412dd96e5b_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第九条（节选）　本市各级人民政府及有关部门、人民法院、人民检察院应当建立健全矛盾纠纷排查预警机制，在矛盾纠纷易发多发领域组织开展排查，及时发现、依法化解矛盾纠纷，并开展针对性动态回访。
各级职责
-/
def check_cc412dd96e5b_9 : Rule := ⟨.localLevels, "本市各级人民政府及有关部门、人民法院、人民检察院", "建立健全矛盾纠纷排查预警机制，在矛盾纠纷易发多发领域组织开展排查，及时发现、依法化解矛盾纠纷，并开展针对性动态回访", false⟩
theorem rule_cc412dd96e5b_9 (xs : List Entry) :
    review check_cc412dd96e5b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc412dd96e5b_9 x :=
  witness _ _
example : tests check_cc412dd96e5b_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第十二条（节选）　任何单位和个人不得涂改、损毁或者擅自移动饮用水水源保护区地理界标、警示标志、拐点界桩或者隔离设施。
普遍禁止
-/
def check_d7fa16089cf9_12 : Rule := ⟨.publicActors, "任何单位和个人", "涂改、损毁或者擅自移动饮用水水源保护区地理界标、警示标志、拐点界桩或者隔离设施", true⟩
theorem rule_d7fa16089cf9_12 (xs : List Entry) :
    review check_d7fa16089cf9_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7fa16089cf9_12 x :=
  witness _ _
example : tests check_d7fa16089cf9_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第二十二条（节选）　乡镇人民政府、街道办事处应当组织指导村民委员会、居民委员会开展饮用水水源保护巡查工作。
乡镇和街道职责
-/
def check_d7fa16089cf9_22 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织指导村民委员会、居民委员会开展饮用水水源保护巡查工作", false⟩
theorem rule_d7fa16089cf9_22 (xs : List Entry) :
    review check_d7fa16089cf9_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7fa16089cf9_22 x :=
  witness _ _
example : tests check_d7fa16089cf9_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
