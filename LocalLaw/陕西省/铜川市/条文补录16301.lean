import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第二十八条（节选）　违反本条例第十七条第三项规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，按照以下规定予以处罚：（一）在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的区域，由城市管理执法主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治；（二）其他区域由住房和城乡建设主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
按引导语核对前两项的归属
-/
def check_4b13ea9cd0e2_28 : Rule :=
  ⟨"违反本条例第十七条第三项规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，按照以下规定予以处罚", .member, "在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的区域，由城市管理执法主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治", "其他区域由住房和城乡建设主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治"⟩
theorem rule_4b13ea9cd0e2_28 (e : Evidence) (i : Position) :
    review check_4b13ea9cd0e2_28 e i = .listed ↔
    e.applies check_4b13ea9cd0e2_28 i (words check_4b13ea9cd0e2_28 i) = .yes ∧
    e.fact check_4b13ea9cd0e2_28 i (words check_4b13ea9cd0e2_28 i) = .yes :=
  positive_iff check_4b13ea9cd0e2_28 e i
example : tests check_4b13ea9cd0e2_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第二十九条（节选）　违反本条例第十八条第二款规定，施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的，按照以下规定予以处罚：（一）在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的区域，由城市管理执法主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治；（二）其他区域由住房和城乡建设主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
按引导语核对前两项的归属
-/
def check_4b13ea9cd0e2_29 : Rule :=
  ⟨"违反本条例第十八条第二款规定，施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的，按照以下规定予以处罚", .member, "在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的区域，由城市管理执法主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治", "其他区域由住房和城乡建设主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治"⟩
theorem rule_4b13ea9cd0e2_29 (e : Evidence) (i : Position) :
    review check_4b13ea9cd0e2_29 e i = .listed ↔
    e.applies check_4b13ea9cd0e2_29 i (words check_4b13ea9cd0e2_29 i) = .yes ∧
    e.fact check_4b13ea9cd0e2_29 i (words check_4b13ea9cd0e2_29 i) = .yes :=
  positive_iff check_4b13ea9cd0e2_29 e i
example : tests check_4b13ea9cd0e2_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第三十条（节选）　违反本条例第十八条第三款规定，建筑土方未及时清运，或者在场地内堆存时未采用密闭式防尘网遮盖的，按照以下规定予以处罚：（一）在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的区域，由城市管理执法主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治；（二）其他区域由住房城乡建设主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
按引导语核对前两项的归属
-/
def check_4b13ea9cd0e2_30 : Rule :=
  ⟨"违反本条例第十八条第三款规定，建筑土方未及时清运，或者在场地内堆存时未采用密闭式防尘网遮盖的，按照以下规定予以处罚", .member, "在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的区域，由城市管理执法主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治", "其他区域由住房城乡建设主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治"⟩
theorem rule_4b13ea9cd0e2_30 (e : Evidence) (i : Position) :
    review check_4b13ea9cd0e2_30 e i = .listed ↔
    e.applies check_4b13ea9cd0e2_30 i (words check_4b13ea9cd0e2_30 i) = .yes ∧
    e.fact check_4b13ea9cd0e2_30 i (words check_4b13ea9cd0e2_30 i) = .yes :=
  positive_iff check_4b13ea9cd0e2_30 e i
example : tests check_4b13ea9cd0e2_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第三十三条（节选）　违反本条例第二十五条第三款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，按照以下规定予以处罚：（一）在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的其他区域，由城市管理执法主管部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款；（二）其他区域由生态环境主管部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
按引导语核对前两项的归属
-/
def check_4b13ea9cd0e2_33 : Rule :=
  ⟨"违反本条例第二十五条第三款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，按照以下规定予以处罚", .member, "在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的其他区域，由城市管理执法主管部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款", "其他区域由生态环境主管部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下的罚款"⟩
theorem rule_4b13ea9cd0e2_33 (e : Evidence) (i : Position) :
    review check_4b13ea9cd0e2_33 e i = .listed ↔
    e.applies check_4b13ea9cd0e2_33 i (words check_4b13ea9cd0e2_33 i) = .yes ∧
    e.fact check_4b13ea9cd0e2_33 i (words check_4b13ea9cd0e2_33 i) = .yes :=
  positive_iff check_4b13ea9cd0e2_33 e i
example : tests check_4b13ea9cd0e2_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第三十五条（节选）　违反本条例第二十六条规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，按照以下规定予以处罚：（一）在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的区域，由城市管理执法主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。（二）其他区域由生态环境主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
按引导语核对前两项的归属
-/
def check_4b13ea9cd0e2_35 : Rule :=
  ⟨"违反本条例第二十六条规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，按照以下规定予以处罚", .member, "在城市建成区以及其他由市、县（区）人民政府确定实行城镇化管理的区域，由城市管理执法主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治", "其他区域由生态环境主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治"⟩
theorem rule_4b13ea9cd0e2_35 (e : Evidence) (i : Position) :
    review check_4b13ea9cd0e2_35 e i = .listed ↔
    e.applies check_4b13ea9cd0e2_35 i (words check_4b13ea9cd0e2_35 i) = .yes ∧
    e.fact check_4b13ea9cd0e2_35 i (words check_4b13ea9cd0e2_35 i) = .yes :=
  positive_iff check_4b13ea9cd0e2_35 e i
example : tests check_4b13ea9cd0e2_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
