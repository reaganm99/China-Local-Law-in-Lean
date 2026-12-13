import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十八条（节选）　市、旗县级人民政府农牧、生态环境、市场监督等主管部门收到举报后，应当按照法定时限进行核查，分别按下列方式处理：（一）符合受理条件且属于本部门管辖的事项，应当予以受理并向举报人出具书面受理告知书；（二）符合受理条件但属于其他部门管辖的事项，应当转送有管辖权的部门，并告知举报人；（三）不符合受理条件的，应当向举报人出具书面不予受理告知书。
按项核对办理要求
-/
def check_011a6b502191_18 : Rule :=
  ⟨"市、旗县级人民政府农牧、生态环境、市场监督等主管部门收到举报后，应当按照法定时限进行核查，分别按下列方式处理：", .duty, ["符合受理条件且属于本部门管辖的事项，应当予以受理并向举报人出具书面受理告知书", "符合受理条件但属于其他部门管辖的事项，应当转送有管辖权的部门，并告知举报人", "不符合受理条件的，应当向举报人出具书面不予受理告知书"]⟩
theorem rule_011a6b502191_18 (i : Nat) (e : Evidence) :
    review check_011a6b502191_18 i e = positive check_011a6b502191_18.mode ↔
    e.scope check_011a6b502191_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_011a6b502191_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_011a6b502191_18 i e
example : tests check_011a6b502191_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二十一条（节选）　根据国家规定需要批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位应当在报送有关部门批准或者核准前，按照下列规定向有关城乡规划行政主管部门申请核发建设项目选址意见书（含设计要点）：（一）国家和自治区有关部门批准或者核准的建设项目，建设项目所在地人民政府城乡规划行政主管部门，提出初审意见，并逐级上报，由自治区人民政府城乡规划行政主管部门核发建设项目选址意见书；（二）市、旗县人民政府有关部门批准或者核准的建设项目，由同级人民政府城乡规划行政主管部门核发建设项目选址意见书。
按项核对办理要求
-/
def check_4e29d5ce8ad7_21 : Rule :=
  ⟨"根据国家规定需要批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位应当在报送有关部门批准或者核准前，按照下列规定向有关城乡规划行政主管部门申请核发建设项目选址意见书（含设计要点）：", .duty, ["国家和自治区有关部门批准或者核准的建设项目，建设项目所在地人民政府城乡规划行政主管部门，提出初审意见，并逐级上报，由自治区人民政府城乡规划行政主管部门核发建设项目选址意见书", "市、旗县人民政府有关部门批准或者核准的建设项目，由同级人民政府城乡规划行政主管部门核发建设项目选址意见书"]⟩
theorem rule_4e29d5ce8ad7_21 (i : Nat) (e : Evidence) :
    review check_4e29d5ce8ad7_21 i e = positive check_4e29d5ce8ad7_21.mode ↔
    e.scope check_4e29d5ce8ad7_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4e29d5ce8ad7_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4e29d5ce8ad7_21 i e
example : tests check_4e29d5ce8ad7_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第十三条（节选）　生活垃圾收集容器应当按照下列规定分类设置：（一）居住区域应当根据实际，科学合理设置可回收物、厨余垃圾、有害垃圾、其他垃圾四类收集容器；（二）办公区域，包括机关、企业事业单位、社会团体的办公场所和写字楼、学校等场所，应当设置可回收物、有害垃圾、其他垃圾收集容器；（三）公共区域，包括城镇道路、机场、车站、广场、商场、公园、体育场馆等公共场所应当设置可回收物和其他垃圾收集容器。
按项核对办理要求
-/
def check_233a3a071395_13 : Rule :=
  ⟨"生活垃圾收集容器应当按照下列规定分类设置：", .duty, ["居住区域应当根据实际，科学合理设置可回收物、厨余垃圾、有害垃圾、其他垃圾四类收集容器", "办公区域，包括机关、企业事业单位、社会团体的办公场所和写字楼、学校等场所，应当设置可回收物、有害垃圾、其他垃圾收集容器", "公共区域，包括城镇道路、机场、车站、广场、商场、公园、体育场馆等公共场所应当设置可回收物和其他垃圾收集容器"]⟩
theorem rule_233a3a071395_13 (i : Nat) (e : Evidence) :
    review check_233a3a071395_13 i e = positive check_233a3a071395_13.mode ↔
    e.scope check_233a3a071395_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_233a3a071395_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_233a3a071395_13 i e
example : tests check_233a3a071395_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第二十二条（节选）　从事生活垃圾分类收集、运输的单位应当按照下列规定，对生活垃圾进行分类收集、分类运输：（一）厨余垃圾和其他垃圾应当及时收运，日产日清，并按照指定时间、路线和要求，运输至处理场所；（二）可回收物，体积大、整体性强、不宜放入生活垃圾收集容器的大件垃圾，应当预约从事生活垃圾分类收集、运输的单位或者再生资源回收经营者上门收集、运输；（三）有害垃圾应当按照相关法律、法规的规定收集、运输。
按项核对办理要求
-/
def check_233a3a071395_22 : Rule :=
  ⟨"从事生活垃圾分类收集、运输的单位应当按照下列规定，对生活垃圾进行分类收集、分类运输：", .duty, ["厨余垃圾和其他垃圾应当及时收运，日产日清，并按照指定时间、路线和要求，运输至处理场所", "可回收物，体积大、整体性强、不宜放入生活垃圾收集容器的大件垃圾，应当预约从事生活垃圾分类收集、运输的单位或者再生资源回收经营者上门收集、运输", "有害垃圾应当按照相关法律、法规的规定收集、运输"]⟩
theorem rule_233a3a071395_22 (i : Nat) (e : Evidence) :
    review check_233a3a071395_22 i e = positive check_233a3a071395_22.mode ↔
    e.scope check_233a3a071395_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_233a3a071395_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_233a3a071395_22 i e
example : tests check_233a3a071395_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第二十一条（节选）　建设单位应当在与物业服务人办理承接物业管理手续二十日前，向物业服务人移交下列事项，并接受旗县级人民政府物业行政主管部门的监督：（一）项目竣工总平面图；（二）单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料以及设施设备的安装、使用和维护保养等技术资料；（三）物业服务用房。
按项核对办理要求
-/
def check_2220f4bfd8f0_21 : Rule :=
  ⟨"建设单位应当在与物业服务人办理承接物业管理手续二十日前，向物业服务人移交下列事项，并接受旗县级人民政府物业行政主管部门的监督：", .duty, ["项目竣工总平面图", "单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料以及设施设备的安装、使用和维护保养等技术资料", "物业服务用房"]⟩
theorem rule_2220f4bfd8f0_21 (i : Nat) (e : Evidence) :
    review check_2220f4bfd8f0_21 i e = positive check_2220f4bfd8f0_21.mode ↔
    e.scope check_2220f4bfd8f0_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2220f4bfd8f0_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2220f4bfd8f0_21 i e
example : tests check_2220f4bfd8f0_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
