import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第二十六条（节选）　对于专利实施后的报酬，被授予专利权的单位未与发明人、设计人约定，也未在其依法制定的规章制度中规定的，应当按照《中华人民共和国专利法实施细则》的相关规定，给予发明人或者设计人报酬。
按明文援引核对办理
-/
def check_44591fc634ca_26 : Rule :=
  ⟨"对于专利实施后的报酬，被授予专利权的单位未与发明人、设计人约定，也未在其依法制定的规章制度中规定的，应当", "按照", "《中华人民共和国专利法实施细则》的相关规定", "给予发明人或者设计人报酬", .direct⟩
theorem rule_44591fc634ca_26 (e : Evidence) :
    review check_44591fc634ca_26 e = success check_44591fc634ca_26.mode ↔
    e.scope check_44591fc634ca_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_44591fc634ca_26.authority = .yes ∧ e.version check_44591fc634ca_26.authority = .yes ∧
    route check_44591fc634ca_26 e = .yes ∧ e.performed check_44591fc634ca_26.act = .yes ∧
    e.conformity check_44591fc634ca_26.authority check_44591fc634ca_26.act = .yes :=
  success_iff check_44591fc634ca_26 e
example : tests check_44591fc634ca_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第六条（节选）　民用机场、铁路车站的控制吸烟工作按照国家有关规定执行。
按明文援引核对办理
-/
def check_c70095156d47_6 : Rule :=
  ⟨"民用机场、铁路车站的控制吸烟工作", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_c70095156d47_6 (e : Evidence) :
    review check_c70095156d47_6 e = success check_c70095156d47_6.mode ↔
    e.scope check_c70095156d47_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c70095156d47_6.authority = .yes ∧ e.version check_c70095156d47_6.authority = .yes ∧
    route check_c70095156d47_6 e = .yes ∧ e.performed check_c70095156d47_6.act = .yes ∧
    e.conformity check_c70095156d47_6.authority check_c70095156d47_6.act = .yes :=
  success_iff check_c70095156d47_6 e
example : tests check_c70095156d47_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十五条（节选）　公园的建设项目设计、施工，应按照建设工程招标投标的有关规定确定设计、施工单位。
按明文援引核对办理
-/
def check_150ddaea0c1c_15 : Rule :=
  ⟨"公园的建设项目设计、施工，应", "按照", "建设工程招标投标的有关规定", "确定设计、施工单位", .direct⟩
theorem rule_150ddaea0c1c_15 (e : Evidence) :
    review check_150ddaea0c1c_15 e = success check_150ddaea0c1c_15.mode ↔
    e.scope check_150ddaea0c1c_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_150ddaea0c1c_15.authority = .yes ∧ e.version check_150ddaea0c1c_15.authority = .yes ∧
    route check_150ddaea0c1c_15 e = .yes ∧ e.performed check_150ddaea0c1c_15.act = .yes ∧
    e.conformity check_150ddaea0c1c_15.authority check_150ddaea0c1c_15.act = .yes :=
  success_iff check_150ddaea0c1c_15 e
example : tests check_150ddaea0c1c_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第四十七条（节选）　本市公园经园林行政管理部门依据本条例及其他法律、法规和规章的有关规定登记确认后向社会公布。
按明文援引核对办理
-/
def check_150ddaea0c1c_47 : Rule :=
  ⟨"本市公园经园林行政管理部门", "依据", "本条例及其他法律、法规和规章的有关规定", "登记确认后向社会公布", .direct⟩
theorem rule_150ddaea0c1c_47 (e : Evidence) :
    review check_150ddaea0c1c_47 e = success check_150ddaea0c1c_47.mode ↔
    e.scope check_150ddaea0c1c_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_150ddaea0c1c_47.authority = .yes ∧ e.version check_150ddaea0c1c_47.authority = .yes ∧
    route check_150ddaea0c1c_47 e = .yes ∧ e.performed check_150ddaea0c1c_47.act = .yes ∧
    e.conformity check_150ddaea0c1c_47.authority check_150ddaea0c1c_47.act = .yes :=
  success_iff check_150ddaea0c1c_47 e
example : tests check_150ddaea0c1c_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第二十八条（节选）　城市管理综合行政执法部门在行政执法活动中，对当事人弃留现场的物品，应当按照本条例第二十七条的规定处理。
按明文援引核对办理
-/
def check_0828bd8d83dc_28 : Rule :=
  ⟨"城市管理综合行政执法部门在行政执法活动中，对当事人弃留现场的物品，应当", "按照", "本条例第二十七条的规定", "处理", .direct⟩
theorem rule_0828bd8d83dc_28 (e : Evidence) :
    review check_0828bd8d83dc_28 e = success check_0828bd8d83dc_28.mode ↔
    e.scope check_0828bd8d83dc_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0828bd8d83dc_28.authority = .yes ∧ e.version check_0828bd8d83dc_28.authority = .yes ∧
    route check_0828bd8d83dc_28 e = .yes ∧ e.performed check_0828bd8d83dc_28.act = .yes ∧
    e.conformity check_0828bd8d83dc_28.authority check_0828bd8d83dc_28.act = .yes :=
  success_iff check_0828bd8d83dc_28 e
example : tests check_0828bd8d83dc_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第十八条（节选）　属于夫妻共有不动产的，受理登记的机构应当依照法律、行政法规的规定予以办理。
按明文援引核对办理
-/
def check_02a158a1f9fd_18 : Rule :=
  ⟨"属于夫妻共有不动产的，受理登记的机构应当", "依照", "法律、行政法规的规定", "予以办理", .direct⟩
theorem rule_02a158a1f9fd_18 (e : Evidence) :
    review check_02a158a1f9fd_18 e = success check_02a158a1f9fd_18.mode ↔
    e.scope check_02a158a1f9fd_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_02a158a1f9fd_18.authority = .yes ∧ e.version check_02a158a1f9fd_18.authority = .yes ∧
    route check_02a158a1f9fd_18 e = .yes ∧ e.performed check_02a158a1f9fd_18.act = .yes ∧
    e.conformity check_02a158a1f9fd_18.authority check_02a158a1f9fd_18.act = .yes :=
  success_iff check_02a158a1f9fd_18 e
example : tests check_02a158a1f9fd_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十三条（节选）　宗教活动场所接受境外团体和个人的捐赠，按照国家有关规定办理。
按明文援引核对办理
-/
def check_6703b884312d_13 : Rule :=
  ⟨"宗教活动场所接受境外团体和个人的捐赠，", "按照", "国家有关规定", "办理", .direct⟩
theorem rule_6703b884312d_13 (e : Evidence) :
    review check_6703b884312d_13 e = success check_6703b884312d_13.mode ↔
    e.scope check_6703b884312d_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6703b884312d_13.authority = .yes ∧ e.version check_6703b884312d_13.authority = .yes ∧
    route check_6703b884312d_13 e = .yes ∧ e.performed check_6703b884312d_13.act = .yes ∧
    e.conformity check_6703b884312d_13.authority check_6703b884312d_13.act = .yes :=
  success_iff check_6703b884312d_13 e
example : tests check_6703b884312d_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第七十四条（节选）　对于本条例涉及的有关许可事项实行告知承诺制的，由交通运输主管部门按照有关规定办理。
按明文援引核对办理
-/
def check_113683b3c590_74 : Rule :=
  ⟨"对于本条例涉及的有关许可事项实行告知承诺制的，由交通运输主管部门", "按照", "有关规定", "办理", .direct⟩
theorem rule_113683b3c590_74 (e : Evidence) :
    review check_113683b3c590_74 e = success check_113683b3c590_74.mode ↔
    e.scope check_113683b3c590_74.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_113683b3c590_74.authority = .yes ∧ e.version check_113683b3c590_74.authority = .yes ∧
    route check_113683b3c590_74 e = .yes ∧ e.performed check_113683b3c590_74.act = .yes ∧
    e.conformity check_113683b3c590_74.authority check_113683b3c590_74.act = .yes :=
  success_iff check_113683b3c590_74 e
example : tests check_113683b3c590_74 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第四十八条（节选）　城市河道管理范围由河堤管理范围和河道两部分组成，其中，河堤管理范围按照《成都市〈中华人民共和国河道管理条例〉实施办法》有关规定执行。
按明文援引核对办理
-/
def check_9d62371b0773_48 : Rule :=
  ⟨"城市河道管理范围由河堤管理范围和河道两部分组成，其中，河堤管理范围", "按照", "《成都市〈中华人民共和国河道管理条例〉实施办法》有关规定", "执行", .direct⟩
theorem rule_9d62371b0773_48 (e : Evidence) :
    review check_9d62371b0773_48 e = success check_9d62371b0773_48.mode ↔
    e.scope check_9d62371b0773_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9d62371b0773_48.authority = .yes ∧ e.version check_9d62371b0773_48.authority = .yes ∧
    route check_9d62371b0773_48 e = .yes ∧ e.performed check_9d62371b0773_48.act = .yes ∧
    e.conformity check_9d62371b0773_48.authority check_9d62371b0773_48.act = .yes :=
  success_iff check_9d62371b0773_48 e
example : tests check_9d62371b0773_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第二十四条（节选）　已取得《建设工程施工许可证》的房地产开发项目，确需在建设项目用地范围内设置临时户外广告宣传本开发项目的，按照本条例第二十二、二十三条的规定执行。
按明文援引核对办理
-/
def check_1d3a7abe210d_24 : Rule :=
  ⟨"已取得《建设工程施工许可证》的房地产开发项目，确需在建设项目用地范围内设置临时户外广告宣传本开发项目的，", "按照", "本条例第二十二、二十三条的规定", "执行", .direct⟩
theorem rule_1d3a7abe210d_24 (e : Evidence) :
    review check_1d3a7abe210d_24 e = success check_1d3a7abe210d_24.mode ↔
    e.scope check_1d3a7abe210d_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1d3a7abe210d_24.authority = .yes ∧ e.version check_1d3a7abe210d_24.authority = .yes ∧
    route check_1d3a7abe210d_24 e = .yes ∧ e.performed check_1d3a7abe210d_24.act = .yes ∧
    e.conformity check_1d3a7abe210d_24.authority check_1d3a7abe210d_24.act = .yes :=
  success_iff check_1d3a7abe210d_24 e
example : tests check_1d3a7abe210d_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第三十五条（节选）　发生数据安全事件时，应当立即采取处置措施，按照规定及时告知用户并向有关部门报告。
按明文援引核对办理
-/
def check_d102e837a934_35 : Rule :=
  ⟨"发生数据安全事件时，应当立即采取处置措施，", "按照", "规定", "及时告知用户并向有关部门报告", .direct⟩
theorem rule_d102e837a934_35 (e : Evidence) :
    review check_d102e837a934_35 e = success check_d102e837a934_35.mode ↔
    e.scope check_d102e837a934_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d102e837a934_35.authority = .yes ∧ e.version check_d102e837a934_35.authority = .yes ∧
    route check_d102e837a934_35 e = .yes ∧ e.performed check_d102e837a934_35.act = .yes ∧
    e.conformity check_d102e837a934_35.authority check_d102e837a934_35.act = .yes :=
  success_iff check_d102e837a934_35 e
example : tests check_d102e837a934_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第三十七条（节选）　负有监督管理职责的主管部门应当受理并按照相关规定及时办理。
按明文援引核对办理
-/
def check_fb6b8ec3676f_37 : Rule :=
  ⟨"负有监督管理职责的主管部门应当受理并", "按照", "相关规定", "及时办理", .direct⟩
theorem rule_fb6b8ec3676f_37 (e : Evidence) :
    review check_fb6b8ec3676f_37 e = success check_fb6b8ec3676f_37.mode ↔
    e.scope check_fb6b8ec3676f_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fb6b8ec3676f_37.authority = .yes ∧ e.version check_fb6b8ec3676f_37.authority = .yes ∧
    route check_fb6b8ec3676f_37 e = .yes ∧ e.performed check_fb6b8ec3676f_37.act = .yes ∧
    e.conformity check_fb6b8ec3676f_37.authority check_fb6b8ec3676f_37.act = .yes :=
  success_iff check_fb6b8ec3676f_37 e
example : tests check_fb6b8ec3676f_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第二十九条（节选）　专用停车场向社会提供经营服务的，按照本条例第二十条、第二十一条、第二十五条、第二十六条、第二十七条、第二十八条的规定执行。
按明文援引核对办理
-/
def check_7ec8d810156a_29 : Rule :=
  ⟨"专用停车场向社会提供经营服务的，", "按照", "本条例第二十条、第二十一条、第二十五条、第二十六条、第二十七条、第二十八条的规定", "执行", .direct⟩
theorem rule_7ec8d810156a_29 (e : Evidence) :
    review check_7ec8d810156a_29 e = success check_7ec8d810156a_29.mode ↔
    e.scope check_7ec8d810156a_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7ec8d810156a_29.authority = .yes ∧ e.version check_7ec8d810156a_29.authority = .yes ∧
    route check_7ec8d810156a_29 e = .yes ∧ e.performed check_7ec8d810156a_29.act = .yes ∧
    e.conformity check_7ec8d810156a_29.authority check_7ec8d810156a_29.act = .yes :=
  success_iff check_7ec8d810156a_29 e
example : tests check_7ec8d810156a_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第二十一条（节选）　市人民代表大会常务委员会审议修改方案，按照本条例第九条第二款的相关规定执行。
按明文援引核对办理
-/
def check_ab30fc61aa5b_21 : Rule :=
  ⟨"市人民代表大会常务委员会审议修改方案，", "按照", "本条例第九条第二款的相关规定", "执行", .direct⟩
theorem rule_ab30fc61aa5b_21 (e : Evidence) :
    review check_ab30fc61aa5b_21 e = success check_ab30fc61aa5b_21.mode ↔
    e.scope check_ab30fc61aa5b_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ab30fc61aa5b_21.authority = .yes ∧ e.version check_ab30fc61aa5b_21.authority = .yes ∧
    route check_ab30fc61aa5b_21 e = .yes ∧ e.performed check_ab30fc61aa5b_21.act = .yes ∧
    e.conformity check_ab30fc61aa5b_21.authority check_ab30fc61aa5b_21.act = .yes :=
  success_iff check_ab30fc61aa5b_21 e
example : tests check_ab30fc61aa5b_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第七十五条（节选）　餐饮服务经营者、单位食堂等在经营服务过程中产生的厨余垃圾和废弃食用油脂，其投放、收集、转运、处置等环节具体操作规范，按照《成都市餐厨垃圾管理办法》有关规定执行。
按明文援引核对办理
-/
def check_2a90d6335968_75 : Rule :=
  ⟨"餐饮服务经营者、单位食堂等在经营服务过程中产生的厨余垃圾和废弃食用油脂，其投放、收集、转运、处置等环节具体操作规范，", "按照", "《成都市餐厨垃圾管理办法》有关规定", "执行", .direct⟩
theorem rule_2a90d6335968_75 (e : Evidence) :
    review check_2a90d6335968_75 e = success check_2a90d6335968_75.mode ↔
    e.scope check_2a90d6335968_75.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2a90d6335968_75.authority = .yes ∧ e.version check_2a90d6335968_75.authority = .yes ∧
    route check_2a90d6335968_75 e = .yes ∧ e.performed check_2a90d6335968_75.act = .yes ∧
    e.conformity check_2a90d6335968_75.authority check_2a90d6335968_75.act = .yes :=
  success_iff check_2a90d6335968_75 e
example : tests check_2a90d6335968_75 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第四十二条（节选）　本市鼓励融资担保公司和科技小额贷款公司开发支持科技创新的产品和服务，对面向科技型小微企业发放小额贷款、提供融资担保等业务的，按照有关规定给予奖励补贴。
按明文援引核对办理
-/
def check_74e310a9e7a9_42 : Rule :=
  ⟨"本市鼓励融资担保公司和科技小额贷款公司开发支持科技创新的产品和服务，对面向科技型小微企业发放小额贷款、提供融资担保等业务的，", "按照", "有关规定", "给予奖励补贴", .direct⟩
theorem rule_74e310a9e7a9_42 (e : Evidence) :
    review check_74e310a9e7a9_42 e = success check_74e310a9e7a9_42.mode ↔
    e.scope check_74e310a9e7a9_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_74e310a9e7a9_42.authority = .yes ∧ e.version check_74e310a9e7a9_42.authority = .yes ∧
    route check_74e310a9e7a9_42 e = .yes ∧ e.performed check_74e310a9e7a9_42.act = .yes ∧
    e.conformity check_74e310a9e7a9_42.authority check_74e310a9e7a9_42.act = .yes :=
  success_iff check_74e310a9e7a9_42 e
example : tests check_74e310a9e7a9_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十一条（节选）　检定、校准周期按照有关规定执行。
按明文援引核对办理
-/
def check_0cf9e7f12707_11 : Rule :=
  ⟨"检定、校准周期", "按照", "有关规定", "执行", .direct⟩
theorem rule_0cf9e7f12707_11 (e : Evidence) :
    review check_0cf9e7f12707_11 e = success check_0cf9e7f12707_11.mode ↔
    e.scope check_0cf9e7f12707_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0cf9e7f12707_11.authority = .yes ∧ e.version check_0cf9e7f12707_11.authority = .yes ∧
    route check_0cf9e7f12707_11 e = .yes ∧ e.performed check_0cf9e7f12707_11.act = .yes ∧
    e.conformity check_0cf9e7f12707_11.authority check_0cf9e7f12707_11.act = .yes :=
  success_iff check_0cf9e7f12707_11 e
example : tests check_0cf9e7f12707_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十四条（节选）　饮用水水源保护区划定后，因公共利益需要、自然环境发生变化等情况需要调整或者取消的，由原提出划定方案的人民政府组织对调整或者取消的必要性、可行性进行论证后，按照本条例第十三条的规定重新报批。
按明文援引核对办理
-/
def check_316db6803b46_14 : Rule :=
  ⟨"饮用水水源保护区划定后，因公共利益需要、自然环境发生变化等情况需要调整或者取消的，由原提出划定方案的人民政府组织对调整或者取消的必要性、可行性进行论证后，", "按照", "本条例第十三条的规定", "重新报批", .direct⟩
theorem rule_316db6803b46_14 (e : Evidence) :
    review check_316db6803b46_14 e = success check_316db6803b46_14.mode ↔
    e.scope check_316db6803b46_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_316db6803b46_14.authority = .yes ∧ e.version check_316db6803b46_14.authority = .yes ∧
    route check_316db6803b46_14 e = .yes ∧ e.performed check_316db6803b46_14.act = .yes ∧
    e.conformity check_316db6803b46_14.authority check_316db6803b46_14.act = .yes :=
  success_iff check_316db6803b46_14 e
example : tests check_316db6803b46_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
