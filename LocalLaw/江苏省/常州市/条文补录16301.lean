import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第五十三条（节选）　在物业管理区域内，任何单位和个人不得有下列行为：（一）损坏或者改变房屋承重结构、主体结构；（二）将不具备防水条件的房间或者阳台改为卫生间、厨房间；
按引导语核对前两项禁止事项
-/
def check_b8e68550ffb2_53 : Rule :=
  ⟨"在物业管理区域内，任何单位和个人不得有下列行为", .ban, "损坏或者改变房屋承重结构、主体结构", "将不具备防水条件的房间或者阳台改为卫生间、厨房间"⟩
theorem rule_b8e68550ffb2_53 (e : Evidence) (i : Position) :
    review check_b8e68550ffb2_53 e i = .prohibited ↔
    e.applies check_b8e68550ffb2_53 i (words check_b8e68550ffb2_53 i) = .yes ∧
    e.fact check_b8e68550ffb2_53 i (words check_b8e68550ffb2_53 i) = .yes :=
  positive_iff check_b8e68550ffb2_53 e i
example : tests check_b8e68550ffb2_53 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第三十一条（节选）　公共汽车客运经营企业应当提供下列服务，保障乘客权利：（一）向乘客提供购票凭证；（二）为老、弱、病、残、孕等乘客提供必要的帮助；
按引导语核对前两项义务
-/
def check_f610e5a9c0ba_31 : Rule :=
  ⟨"公共汽车客运经营企业应当提供下列服务，保障乘客权利", .must, "向乘客提供购票凭证", "为老、弱、病、残、孕等乘客提供必要的帮助"⟩
theorem rule_f610e5a9c0ba_31 (e : Evidence) (i : Position) :
    review check_f610e5a9c0ba_31 e i = .fulfilled ↔
    e.applies check_f610e5a9c0ba_31 i (words check_f610e5a9c0ba_31 i) = .yes ∧
    e.fact check_f610e5a9c0ba_31 i (words check_f610e5a9c0ba_31 i) = .yes :=
  positive_iff check_f610e5a9c0ba_31 e i
example : tests check_f610e5a9c0ba_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三十四条（节选）　在历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、传统街巷、道路等；
按引导语核对前两项禁止事项
-/
def check_b939f66f4944_34 : Rule :=
  ⟨"在历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、传统街巷、道路等"⟩
theorem rule_b939f66f4944_34 (e : Evidence) (i : Position) :
    review check_b939f66f4944_34 e i = .prohibited ↔
    e.applies check_b939f66f4944_34 i (words check_b939f66f4944_34 i) = .yes ∧
    e.fact check_b939f66f4944_34 i (words check_b939f66f4944_34 i) = .yes :=
  positive_iff check_b939f66f4944_34 e i
example : tests check_b939f66f4944_34 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第十一条（节选）　重要保护区由核心保护区以外的下列区域构成：（一）沙河、大溪水库来水山体山脊线以内区域；（二）主要入湖河道口（洙漕河、徐家园河、平桥河、中田河）上溯两千米、沿岸坡坝脚外两侧各五百米范围区域；
按引导语核对前两项的归属
-/
def check_766cd8f4d8c7_11 : Rule :=
  ⟨"重要保护区由核心保护区以外的下列区域构成", .member, "沙河、大溪水库来水山体山脊线以内区域", "主要入湖河道口（洙漕河、徐家园河、平桥河、中田河）上溯两千米、沿岸坡坝脚外两侧各五百米范围区域"⟩
theorem rule_766cd8f4d8c7_11 (e : Evidence) (i : Position) :
    review check_766cd8f4d8c7_11 e i = .listed ↔
    e.applies check_766cd8f4d8c7_11 i (words check_766cd8f4d8c7_11 i) = .yes ∧
    e.fact check_766cd8f4d8c7_11 i (words check_766cd8f4d8c7_11 i) = .yes :=
  positive_iff check_766cd8f4d8c7_11 e i
example : tests check_766cd8f4d8c7_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第三十三条（节选）　卫生健康、医疗保障、民政等部门应当推进老年人医疗卫生服务进入社区和家庭，指导、督促基层医疗卫生机构为居家老年人提供下列服务：（一）完善老年人健康管理体系，建立个人健康档案，开展健康咨询、疾病预防、心理健康等公共卫生服务以及自救和自我保健等健康指导；（二）建立家庭医生签约制度，推动社区卫生服务机构全科医生与居家老年人开展签约服务，为患常见病、慢性病的老年人开展跟踪防治服务，为失智失能、行动不便的老年人提供预约上门服务；
按引导语核对前两项的归属
-/
def check_6849e1409f67_33 : Rule :=
  ⟨"卫生健康、医疗保障、民政等部门应当推进老年人医疗卫生服务进入社区和家庭，指导、督促基层医疗卫生机构为居家老年人提供下列服务", .member, "完善老年人健康管理体系，建立个人健康档案，开展健康咨询、疾病预防、心理健康等公共卫生服务以及自救和自我保健等健康指导", "建立家庭医生签约制度，推动社区卫生服务机构全科医生与居家老年人开展签约服务，为患常见病、慢性病的老年人开展跟踪防治服务，为失智失能、行动不便的老年人提供预约上门服务"⟩
theorem rule_6849e1409f67_33 (e : Evidence) (i : Position) :
    review check_6849e1409f67_33 e i = .listed ↔
    e.applies check_6849e1409f67_33 i (words check_6849e1409f67_33 i) = .yes ∧
    e.fact check_6849e1409f67_33 i (words check_6849e1409f67_33 i) = .yes :=
  positive_iff check_6849e1409f67_33 e i
example : tests check_6849e1409f67_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第六条（节选）　焦溪古镇保护机构（以下简称古镇保护机构）具体负责下列工作：（一）执行焦溪古镇保护规划；（二）建立古镇保护对象档案；
按引导语核对前两项的归属
-/
def check_26eddc1a7457_6 : Rule :=
  ⟨"焦溪古镇保护机构（以下简称古镇保护机构）具体负责下列工作", .member, "执行焦溪古镇保护规划", "建立古镇保护对象档案"⟩
theorem rule_26eddc1a7457_6 (e : Evidence) (i : Position) :
    review check_26eddc1a7457_6 e i = .listed ↔
    e.applies check_26eddc1a7457_6 i (words check_26eddc1a7457_6 i) = .yes ∧
    e.fact check_26eddc1a7457_6 i (words check_26eddc1a7457_6 i) = .yes :=
  positive_iff check_26eddc1a7457_6 e i
example : tests check_26eddc1a7457_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第十五条（节选）　在焦溪古镇保护范围内禁止以下行为：（一）破坏不可移动文物、历史建筑和传统风貌建筑；（二）擅自占用、填堵、围垦河道；
按引导语核对前两项禁止事项
-/
def check_26eddc1a7457_15 : Rule :=
  ⟨"在焦溪古镇保护范围内禁止以下行为", .ban, "破坏不可移动文物、历史建筑和传统风貌建筑", "擅自占用、填堵、围垦河道"⟩
theorem rule_26eddc1a7457_15 (e : Evidence) (i : Position) :
    review check_26eddc1a7457_15 e i = .prohibited ↔
    e.applies check_26eddc1a7457_15 i (words check_26eddc1a7457_15 i) = .yes ∧
    e.fact check_26eddc1a7457_15 i (words check_26eddc1a7457_15 i) = .yes :=
  positive_iff check_26eddc1a7457_15 e i
example : tests check_26eddc1a7457_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第四十八条（节选）　下列依法需要公告的事项，公安机关交通管理部门应当按照规定予以公告，同时可以在互联网公众信息平台发布：（一）需要采取限制交通措施或者作出与公众道路交通活动直接有关的决定的；（二）增设或者调换限速、单行、禁止转弯等禁令性交通标志、标线的；
按引导语核对前两项的归属
-/
def check_924585373bff_48 : Rule :=
  ⟨"下列依法需要公告的事项，公安机关交通管理部门应当按照规定予以公告，同时可以在互联网公众信息平台发布", .member, "需要采取限制交通措施或者作出与公众道路交通活动直接有关的决定的", "增设或者调换限速、单行、禁止转弯等禁令性交通标志、标线的"⟩
theorem rule_924585373bff_48 (e : Evidence) (i : Position) :
    review check_924585373bff_48 e i = .listed ↔
    e.applies check_924585373bff_48 i (words check_924585373bff_48 i) = .yes ∧
    e.fact check_924585373bff_48 i (words check_924585373bff_48 i) = .yes :=
  positive_iff check_924585373bff_48 e i
example : tests check_924585373bff_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第六十条（节选）　在道路上驾驶机动车，违反本条例第三十条规定，由公安机关交通管理部门按照下列规定处罚：（一）驾驶汽车未按照规定使用安全带的，处警告或者五十元罚款；（二）有穿拖鞋或者跟高四厘米以上的高跟鞋、赤脚等妨碍安全驾驶行为的，处警告或者五十元罚款；
按引导语核对前两项的归属
-/
def check_924585373bff_60 : Rule :=
  ⟨"在道路上驾驶机动车，违反本条例第三十条规定，由公安机关交通管理部门按照下列规定处罚", .member, "驾驶汽车未按照规定使用安全带的，处警告或者五十元罚款", "有穿拖鞋或者跟高四厘米以上的高跟鞋、赤脚等妨碍安全驾驶行为的，处警告或者五十元罚款"⟩
theorem rule_924585373bff_60 (e : Evidence) (i : Position) :
    review check_924585373bff_60 e i = .listed ↔
    e.applies check_924585373bff_60 i (words check_924585373bff_60 i) = .yes ∧
    e.fact check_924585373bff_60 i (words check_924585373bff_60 i) = .yes :=
  positive_iff check_924585373bff_60 e i
example : tests check_924585373bff_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
