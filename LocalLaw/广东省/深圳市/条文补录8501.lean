import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第三十七条（节选）　市人民代表大会或者常务委员会审查和批准市国有资产收益的预算和决算参照本规定执行。
参照执行与事项核对
-/
def check_4900fe93bf39_37 : Rule :=
  ⟨none, "市人民代表大会或者常务委员会审查和批准市国有资产收益的预算和决算", .byReference, "本规定执行", false⟩
theorem rule_4900fe93bf39_37 (e : Evidence) :
    review check_4900fe93bf39_37 e = expected check_4900fe93bf39_37 ↔ applies check_4900fe93bf39_37 e :=
  conclusion_iff check_4900fe93bf39_37 e
example : tests check_4900fe93bf39_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二条（节选）　市人大常委会对本市国家机关工作人员的任免、决定任免、批准任免、接受辞职、撤职以及代理职务的决定等事项适用本条例。
直接适用与事项核对
-/
def check_35651e14deb9_2 : Rule :=
  ⟨none, "市人大常委会对本市国家机关工作人员的任免、决定任免、批准任免、接受辞职、撤职以及代理职务的决定等事项", .direct, "本条例", false⟩
theorem rule_35651e14deb9_2 (e : Evidence) :
    review check_35651e14deb9_2 e = expected check_35651e14deb9_2 ↔ applies check_35651e14deb9_2 e :=
  conclusion_iff check_35651e14deb9_2 e
example : tests check_35651e14deb9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第二十条（节选）　市人民代表大会决定将代表议案交由市中级人民法院、市人民检察院或者其他部门办理的，参照本规定执行。
参照执行与事项核对
-/
def check_058c7ceaaf3c_20 : Rule :=
  ⟨none, "市人民代表大会决定将代表议案交由市中级人民法院、市人民检察院或者其他部门办理的", .byReference, "本规定执行", false⟩
theorem rule_058c7ceaaf3c_20 (e : Evidence) :
    review check_058c7ceaaf3c_20 e = expected check_058c7ceaaf3c_20 ↔ applies check_058c7ceaaf3c_20 e :=
  conclusion_iff check_058c7ceaaf3c_20 e
example : tests check_058c7ceaaf3c_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十八条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_eed50226ea34_88 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_eed50226ea34_88 (e : Evidence) :
    review check_eed50226ea34_88 e = expected check_eed50226ea34_88 ↔ applies check_eed50226ea34_88 e :=
  conclusion_iff check_eed50226ea34_88 e
example : tests check_eed50226ea34_88 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第六十二条（节选）　招收全日制学生的其他教育机构，面向青少年的培训机构以及从事学前教育的幼儿园的安全管理，参照本条例执行。
参照执行与事项核对
-/
def check_63f3a9233628_62 : Rule :=
  ⟨none, "招收全日制学生的其他教育机构，面向青少年的培训机构以及从事学前教育的幼儿园的安全管理", .byReference, "本条例执行", false⟩
theorem rule_63f3a9233628_62 (e : Evidence) :
    review check_63f3a9233628_62 e = expected check_63f3a9233628_62 ↔ applies check_63f3a9233628_62 e :=
  conclusion_iff check_63f3a9233628_62 e
example : tests check_63f3a9233628_62 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第三十一条（节选）　对有关社会团体或者其他组织实施法律、法规情况的执法检查，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_8fc50242d53c_31 : Rule :=
  ⟨none, "对有关社会团体或者其他组织实施法律、法规情况的执法检查", .byReference, "本条例有关规定执行", true⟩
theorem rule_8fc50242d53c_31 (e : Evidence) :
    review check_8fc50242d53c_31 e = expected check_8fc50242d53c_31 ↔ applies check_8fc50242d53c_31 e :=
  conclusion_iff check_8fc50242d53c_31 e
example : tests check_8fc50242d53c_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第二条（节选）　本市建筑废弃物的减排与回收利用及其监督管理适用本条例。
直接适用与事项核对
-/
def check_520bbccb31f3_2 : Rule :=
  ⟨none, "本市建筑废弃物的减排与回收利用及其监督管理", .direct, "本条例", false⟩
theorem rule_520bbccb31f3_2 (e : Evidence) :
    review check_520bbccb31f3_2 e = expected check_520bbccb31f3_2 ↔ applies check_520bbccb31f3_2 e :=
  conclusion_iff check_520bbccb31f3_2 e
example : tests check_520bbccb31f3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第二条（节选）　在深圳海域内从事航行、停泊和作业等与海上交通安全有关的活动，适用本条例。
直接适用与事项核对
-/
def check_160e86615b3c_2 : Rule :=
  ⟨none, "在深圳海域内从事航行、停泊和作业等与海上交通安全有关的活动", .direct, "本条例", false⟩
theorem rule_160e86615b3c_2 (e : Evidence) :
    review check_160e86615b3c_2 e = expected check_160e86615b3c_2 ↔ applies check_160e86615b3c_2 e :=
  conclusion_iff check_160e86615b3c_2 e
example : tests check_160e86615b3c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第二条（节选）　深圳市生活垃圾分类投放、分类收集、分类运输、分类处理、源头减量及其相关管理活动适用本条例。
直接适用与事项核对
-/
def check_c9757f2a337c_2 : Rule :=
  ⟨none, "深圳市生活垃圾分类投放、分类收集、分类运输、分类处理、源头减量及其相关管理活动", .direct, "本条例", false⟩
theorem rule_c9757f2a337c_2 (e : Evidence) :
    review check_c9757f2a337c_2 e = expected check_c9757f2a337c_2 ↔ applies check_c9757f2a337c_2 e :=
  conclusion_iff check_c9757f2a337c_2 e
example : tests check_c9757f2a337c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第二条（节选）　深圳市行政区域内所进行的职业训练活动适用本条例。
直接适用与事项核对
-/
def check_7dfff63d680e_2 : Rule :=
  ⟨none, "深圳市行政区域内所进行的职业训练活动", .direct, "本条例", false⟩
theorem rule_7dfff63d680e_2 (e : Evidence) :
    review check_7dfff63d680e_2 e = expected check_7dfff63d680e_2 ↔ applies check_7dfff63d680e_2 e :=
  conclusion_iff check_7dfff63d680e_2 e
example : tests check_7dfff63d680e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第二条（节选）　本市食用农产品生产、经营和监督管理活动适用本条例。
直接适用与事项核对
-/
def check_cff8faa8eba1_2 : Rule :=
  ⟨none, "本市食用农产品生产、经营和监督管理活动", .direct, "本条例", false⟩
theorem rule_cff8faa8eba1_2 (e : Evidence) :
    review check_cff8faa8eba1_2 e = expected check_cff8faa8eba1_2 ↔ applies check_cff8faa8eba1_2 e :=
  conclusion_iff check_cff8faa8eba1_2 e
example : tests check_cff8faa8eba1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
