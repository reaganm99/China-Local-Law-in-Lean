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

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区养犬管理工作。
乡镇和街道职责
-/
def check_4f3fb5581378_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区养犬管理工作", false⟩
theorem rule_4f3fb5581378_6 (xs : List Entry) :
    review check_4f3fb5581378_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f3fb5581378_6 x :=
  witness _ _
example : tests check_4f3fb5581378_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第二十五条（节选）　任何单位和个人不得阻碍停车泊位的正常使用。
普遍禁止
-/
def check_9747cfaed074_25 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍停车泊位的正常使用", true⟩
theorem rule_9747cfaed074_25 (xs : List Entry) :
    review check_9747cfaed074_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9747cfaed074_25 x :=
  witness _ _
example : tests check_9747cfaed074_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合相关部门做好本辖区内燃气安全管理工作。
乡镇和街道职责
-/
def check_20b1da958355_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合相关部门做好本辖区内燃气安全管理工作", false⟩
theorem rule_20b1da958355_4 (xs : List Entry) :
    review check_20b1da958355_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20b1da958355_4 x :=
  witness _ _
example : tests check_20b1da958355_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第六条（节选）　村（居）民委员会应当加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作。
村居委员会职责
-/
def check_a05c95beddff_6 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作", false⟩
theorem rule_a05c95beddff_6 (xs : List Entry) :
    review check_a05c95beddff_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a05c95beddff_6 x :=
  witness _ _
example : tests check_a05c95beddff_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
原文节选
第九条（节选）　村民委员会、居民委员会应当加强日常宣传、引导、监督，组织属地管理区域的村民、居民以及住宿、餐饮、物业服务企业等单位，制定烟花爆竹和大盘香燃放管理公约，并监督实施。
村居委员会职责
-/
def check_deec2c884fd2_9 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强日常宣传、引导、监督，组织属地管理区域的村民、居民以及住宿、餐饮、物业服务企业等单位，制定烟花爆竹和大盘香燃放管理公约，并监督实施", false⟩
theorem rule_deec2c884fd2_9 (xs : List Entry) :
    review check_deec2c884fd2_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_deec2c884fd2_9 x :=
  witness _ _
example : tests check_deec2c884fd2_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当做好本辖区内的饮用水水源保护工作，配合有关部门做好饮用水水源保护的监督管理工作。
乡镇和街道职责
-/
def check_52420e97313a_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内的饮用水水源保护工作，配合有关部门做好饮用水水源保护的监督管理工作", false⟩
theorem rule_52420e97313a_7 (xs : List Entry) :
    review check_52420e97313a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52420e97313a_7 x :=
  witness _ _
example : tests check_52420e97313a_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当督促和指导分散式饮用水水源所在地村（居）民委员会制订饮用水水源保护公约，明确保护范围，落实保护措施。
乡镇和街道职责
-/
def check_52420e97313a_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "督促和指导分散式饮用水水源所在地村（居）民委员会制订饮用水水源保护公约，明确保护范围，落实保护措施", false⟩
theorem rule_52420e97313a_13 (xs : List Entry) :
    review check_52420e97313a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52420e97313a_13 x :=
  witness _ _
example : tests check_52420e97313a_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第十四条（节选）　任何单位和个人不得损毁、擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施和视频监控设备。
普遍禁止
-/
def check_52420e97313a_14 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施和视频监控设备", true⟩
theorem rule_52420e97313a_14 (xs : List Entry) :
    review check_52420e97313a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52420e97313a_14 x :=
  witness _ _
example : tests check_52420e97313a_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
