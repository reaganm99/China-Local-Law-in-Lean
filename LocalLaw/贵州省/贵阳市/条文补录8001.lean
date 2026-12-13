import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第三十二条（节选）　街道办事处参照本条例规定的乡镇人民政府职责，对辖区内农村村民住宅建设进行管理，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_bb6772669a0f_32 : Rule :=
  ⟨"街道办事处参照本条例规定的乡镇人民政府职责，对辖区内农村村民住宅建设进行管理，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_bb6772669a0f_32 (e : Evidence) :
    review check_bb6772669a0f_32 e = branch check_bb6772669a0f_32 ↔ matched check_bb6772669a0f_32 e :=
  branch_iff check_bb6772669a0f_32 e
example : tests check_bb6772669a0f_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第三十一条（节选）　社会资本投资建设并依法取得地下建设用地使用权的地下建设项目，按照谁投资、谁受益的原则，依法自主经营、转让、出资、租赁或者抵押，但法律另有规定的除外。
另有规定例外核对
-/
def check_6af9e89ced0c_31 : Rule :=
  ⟨"社会资本投资建设并依法取得地下建设用地使用权的地下建设项目，按照谁投资、谁受益的原则，依法自主经营、转让、出资、租赁或者抵押，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_6af9e89ced0c_31 (e : Evidence) :
    review check_6af9e89ced0c_31 e = branch check_6af9e89ced0c_31 ↔ matched check_6af9e89ced0c_31 e :=
  branch_iff check_6af9e89ced0c_31 e
example : tests check_6af9e89ced0c_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第十二条（节选）　除法律、法规另有规定外，本市以汉语文出版的报纸、期刊、图书、音像制品以及其他出版物应当使用普通话和规范汉字。
另有规定例外核对
-/
def check_85adbc4b9672_12 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，本市以汉语文出版的报纸、期刊、图书、音像制品以及其他出版物应当使用普通话和规范汉字", .law, [.regulation], false⟩
theorem rule_85adbc4b9672_12 (e : Evidence) :
    review check_85adbc4b9672_12 e = branch check_85adbc4b9672_12 ↔ matched check_85adbc4b9672_12 e :=
  branch_iff check_85adbc4b9672_12 e
example : tests check_85adbc4b9672_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第十五条（节选）　除法律、法规另有规定外，汉语拼音不得单独使用，需要使用汉语拼音的，应当加注在规范汉字的下方。
另有规定例外核对
-/
def check_85adbc4b9672_15 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，汉语拼音不得单独使用，需要使用汉语拼音的，应当加注在规范汉字的下方", .law, [.regulation], false⟩
theorem rule_85adbc4b9672_15 (e : Evidence) :
    review check_85adbc4b9672_15 e = branch check_85adbc4b9672_15 ↔ matched check_85adbc4b9672_15 e :=
  branch_iff check_85adbc4b9672_15 e
example : tests check_85adbc4b9672_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第二十四条（节选）　除法律、法规另有规定外，评价结果应当向社会公布。
另有规定例外核对
-/
def check_de214a59729b_24 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，评价结果应当向社会公布", .law, [.regulation], false⟩
theorem rule_de214a59729b_24 (e : Evidence) :
    review check_de214a59729b_24 e = branch check_de214a59729b_24 ↔ matched check_de214a59729b_24 e :=
  branch_iff check_de214a59729b_24 e
example : tests check_de214a59729b_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第二条（节选）　革命烈士，少数民族，香港、澳门特别行政区居民，台湾同胞，华侨和外国人的殡葬活动及其管理，法律法规另有规定的，从其规定。
另有规定援引核对
-/
def check_db227fe0cec8_2 : Rule :=
  ⟨"革命烈士，少数民族，香港、澳门特别行政区居民，台湾同胞，华侨和外国人的殡葬活动及其管理，", "法律法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_db227fe0cec8_2 (e : Evidence) :
    review check_db227fe0cec8_2 e = branch check_db227fe0cec8_2 ↔ matched check_db227fe0cec8_2 e :=
  branch_iff check_db227fe0cec8_2 e
example : tests check_db227fe0cec8_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十七条（节选）　除法律、法规另有规定外，遗体接运、火化服务由火葬场或者具有遗体火化功能的殡仪馆提供。
另有规定例外核对
-/
def check_db227fe0cec8_17 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，遗体接运、火化服务由火葬场或者具有遗体火化功能的殡仪馆提供", .law, [.regulation], false⟩
theorem rule_db227fe0cec8_17 (e : Evidence) :
    review check_db227fe0cec8_17 e = branch check_db227fe0cec8_17 ↔ matched check_db227fe0cec8_17 e :=
  branch_iff check_db227fe0cec8_17 e
example : tests check_db227fe0cec8_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
