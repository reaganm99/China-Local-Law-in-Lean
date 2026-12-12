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

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第十二条（节选）　任何单位和个人不得擅自设置、移动、遮挡或者涂改、损毁保护标志。
普遍禁止
-/
def check_44cd8f29d895_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、遮挡或者涂改、损毁保护标志", true⟩
theorem rule_44cd8f29d895_12 (xs : List Entry) :
    review check_44cd8f29d895_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44cd8f29d895_12 x :=
  witness _ _
example : tests check_44cd8f29d895_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内制止餐饮浪费工作，指导承办婚丧嫁娶宴席的餐饮服务经营者提高餐品和服务质量，采用自助餐、分餐制等形式，科学设计宴席菜单，按照用餐人数配置餐品、安排流程、提供餐台数量。
乡镇和街道职责
-/
def check_ae4a7c487d4c_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内制止餐饮浪费工作，指导承办婚丧嫁娶宴席的餐饮服务经营者提高餐品和服务质量，采用自助餐、分餐制等形式，科学设计宴席菜单，按照用餐人数配置餐品、安排流程、提供餐台数量", false⟩
theorem rule_ae4a7c487d4c_4 (xs : List Entry) :
    review check_ae4a7c487d4c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae4a7c487d4c_4 x :=
  witness _ _
example : tests check_ae4a7c487d4c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合市、县级人民政府及有关部门做好辖区内燃气安全管理工作。
乡镇和街道职责
-/
def check_4d130ce14541_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合市、县级人民政府及有关部门做好辖区内燃气安全管理工作", false⟩
theorem rule_4d130ce14541_4 (xs : List Entry) :
    review check_4d130ce14541_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d130ce14541_4 x :=
  witness _ _
example : tests check_4d130ce14541_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第二十二条（节选）　任何单位和个人都应当支持、配合燃气安全事故抢险处置工作，并依法提供便利条件。
普遍义务
-/
def check_4d130ce14541_22 : Rule := ⟨.publicActors, "任何单位和个人都", "支持、配合燃气安全事故抢险处置工作，并依法提供便利条件", false⟩
theorem rule_4d130ce14541_22 (xs : List Entry) :
    review check_4d130ce14541_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d130ce14541_22 x :=
  witness _ _
example : tests check_4d130ce14541_22 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当加强对老年助餐服务的监督管理，指导村（社区）建立健全老年助餐服务的运营管理机制。
乡镇和街道职责
-/
def check_512b1c21eed5_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对老年助餐服务的监督管理，指导村（社区）建立健全老年助餐服务的运营管理机制", false⟩
theorem rule_512b1c21eed5_16 (xs : List Entry) :
    review check_512b1c21eed5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_512b1c21eed5_16 x :=
  witness _ _
example : tests check_512b1c21eed5_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第五条（节选）　村（居）民委员会应当协助人民政府和有关主管部门依法做好饮用水水源保护的相关工作。
村居委员会职责
-/
def check_45ea263bbe27_5 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府和有关主管部门依法做好饮用水水源保护的相关工作", false⟩
theorem rule_45ea263bbe27_5 (xs : List Entry) :
    review check_45ea263bbe27_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45ea263bbe27_5 x :=
  witness _ _
example : tests check_45ea263bbe27_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内红高粱生产环境保护的具体工作。
乡镇和街道职责
-/
def check_784c67c78cf2_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内红高粱生产环境保护的具体工作", false⟩
theorem rule_784c67c78cf2_4 (xs : List Entry) :
    review check_784c67c78cf2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_784c67c78cf2_4 x :=
  witness _ _
example : tests check_784c67c78cf2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第十条（节选）　县级以上人民政府应当建立违法建设监测信息平台，整合城乡规划、住房城乡建设、城市管理、生态环境、交通运输、应急管理、人民防空、河道管理、文物保护、不动产权属登记等部门和机构的电子政务网络和城市基础地理信息系统等信息资源，实现信息互通共享，推行运用卫星遥感、航拍、物联网等手段预防和发现违法建设。
县级以上职责
-/
def check_a47651b214d0_10 : Rule := ⟨.countyUp, "县级以上人民政府", "建立违法建设监测信息平台，整合城乡规划、住房城乡建设、城市管理、生态环境、交通运输、应急管理、人民防空、河道管理、文物保护、不动产权属登记等部门和机构的电子政务网络和城市基础地理信息系统等信息资源，实现信息互通共享，推行运用卫星遥感、航拍、物联网等手段预防和发现违法建设", false⟩
theorem rule_a47651b214d0_10 (xs : List Entry) :
    review check_a47651b214d0_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a47651b214d0_10 x :=
  witness _ _
example : tests check_a47651b214d0_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
