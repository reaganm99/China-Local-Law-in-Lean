import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第四十二条（节选）　违反本条例第十条第二款第一项规定，生产、销售不符合保障人体健康和人身、财产安全的地方标准的产品的，由质量技术监督部门或者工商行政管理部门按照各自职责责令停止生产、销售，
机关承办候选逐项核对
-/
def check_0dd2d8b7571c_42 : Rule :=
  ⟨"违反本条例第十条第二款第一项规定，生产、销售不符合保障人体健康和人身、财产安全的地方标准的产品的，", "质量技术监督部门", "工商行政管理部门", "按照各自职责责令停止生产、销售"⟩
theorem rule_0dd2d8b7571c_42 (e : Evidence) :
    review check_0dd2d8b7571c_42 e = .found ↔ (e check_0dd2d8b7571c_42).applicable = .yes ∧
      (documented check_0dd2d8b7571c_42 e check_0dd2d8b7571c_42.first ∨ documented check_0dd2d8b7571c_42 e check_0dd2d8b7571c_42.second) :=
  found_iff check_0dd2d8b7571c_42 e
example : tests check_0dd2d8b7571c_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第四十八条（节选）　违反本条例第十六条规定，生产者、销售者、服务业经营者在生产、销售、经营活动中有第一项至第五项禁止行为的，由质量技术监督部门或者工商行政管理部门按照各自职责责令改正；
机关承办候选逐项核对
-/
def check_0dd2d8b7571c_48 : Rule :=
  ⟨"违反本条例第十六条规定，生产者、销售者、服务业经营者在生产、销售、经营活动中有第一项至第五项禁止行为的，", "质量技术监督部门", "工商行政管理部门", "按照各自职责责令改正"⟩
theorem rule_0dd2d8b7571c_48 (e : Evidence) :
    review check_0dd2d8b7571c_48 e = .found ↔ (e check_0dd2d8b7571c_48).applicable = .yes ∧
      (documented check_0dd2d8b7571c_48 e check_0dd2d8b7571c_48.first ∨ documented check_0dd2d8b7571c_48 e check_0dd2d8b7571c_48.second) :=
  found_iff check_0dd2d8b7571c_48 e
example : tests check_0dd2d8b7571c_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十八条（节选）　部门或机构无法协调的，由部门或机构提请本级人民政府协调，
机关承办候选逐项核对
-/
def check_6021afe05ab6_28 : Rule :=
  ⟨"部门或机构无法协调的，", "部门", "机构", "提请本级人民政府协调"⟩
theorem rule_6021afe05ab6_28 (e : Evidence) :
    review check_6021afe05ab6_28 e = .found ↔ (e check_6021afe05ab6_28).applicable = .yes ∧
      (documented check_6021afe05ab6_28 e check_6021afe05ab6_28.first ∨ documented check_6021afe05ab6_28 e check_6021afe05ab6_28.second) :=
  found_iff check_6021afe05ab6_28 e
example : tests check_6021afe05ab6_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第五十一条（节选）　当选代表名单由选举委员会或者人民代表大会主席团予以公布。
机关承办候选逐项核对
-/
def check_2a1150c521ab_51 : Rule :=
  ⟨"当选代表名单", "选举委员会", "人民代表大会主席团", "予以公布"⟩
theorem rule_2a1150c521ab_51 (e : Evidence) :
    review check_2a1150c521ab_51 e = .found ↔ (e check_2a1150c521ab_51).applicable = .yes ∧
      (documented check_2a1150c521ab_51 e check_2a1150c521ab_51.first ∨ documented check_2a1150c521ab_51 e check_2a1150c521ab_51.second) :=
  found_iff check_2a1150c521ab_51 e
example : tests check_2a1150c521ab_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第六条（节选）　在增殖和保护渔业资源、发展渔业生产、进行渔业科学技术研究和引进推广先进技术等方面成绩显著的单位和个人，由市和区县（自治县）人民政府或者渔业行政主管部门给予表彰。
机关承办候选逐项核对
-/
def check_d8770e9b5b00_6 : Rule :=
  ⟨"在增殖和保护渔业资源、发展渔业生产、进行渔业科学技术研究和引进推广先进技术等方面成绩显著的单位和个人，", "市和区县（自治县）人民政府", "渔业行政主管部门", "给予表彰"⟩
theorem rule_d8770e9b5b00_6 (e : Evidence) :
    review check_d8770e9b5b00_6 e = .found ↔ (e check_d8770e9b5b00_6).applicable = .yes ∧
      (documented check_d8770e9b5b00_6 e check_d8770e9b5b00_6.first ∨ documented check_d8770e9b5b00_6 e check_d8770e9b5b00_6.second) :=
  found_iff check_d8770e9b5b00_6 e
example : tests check_d8770e9b5b00_6 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第五条（节选）　居民委员会成员的具体名额在街道办事处指导下，由居民会议或者居民代表会议根据本社区实际情况决定。
会议承办候选逐项核对
-/
def check_5dc78122069b_5 : Rule :=
  ⟨"居民委员会成员的具体名额在街道办事处指导下，", "居民会议", "居民代表会议", "根据本社区实际情况决定"⟩
theorem rule_5dc78122069b_5 (e : Evidence) :
    review check_5dc78122069b_5 e = .found ↔ (e check_5dc78122069b_5).applicable = .yes ∧
      (documented check_5dc78122069b_5 e check_5dc78122069b_5.first ∨ documented check_5dc78122069b_5 e check_5dc78122069b_5.second) :=
  found_iff check_5dc78122069b_5 e
example : tests check_5dc78122069b_5 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十八条（节选）　各级人民政府及所属部门或单位委托工会承办的活动，其经费应当由各级人民政府及所属部门或单位承担。
机关承办候选逐项核对
-/
def check_bbaa37f8d789_38 : Rule :=
  ⟨"各级人民政府及所属部门或单位委托工会承办的活动，其经费应当", "各级人民政府及所属部门", "单位", "承担"⟩
theorem rule_bbaa37f8d789_38 (e : Evidence) :
    review check_bbaa37f8d789_38 e = .found ↔ (e check_bbaa37f8d789_38).applicable = .yes ∧
      (documented check_bbaa37f8d789_38 e check_bbaa37f8d789_38.first ∨ documented check_bbaa37f8d789_38 e check_bbaa37f8d789_38.second) :=
  found_iff check_bbaa37f8d789_38 e
example : tests check_bbaa37f8d789_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第五条（节选）　村民委员会成员的具体名额，在乡、民族乡、镇人民政府指导下，由村民会议或者村民代表会议根据本村实际情况决定。
会议承办候选逐项核对
-/
def check_8932e57a0540_5 : Rule :=
  ⟨"村民委员会成员的具体名额，在乡、民族乡、镇人民政府指导下，", "村民会议", "村民代表会议", "根据本村实际情况决定"⟩
theorem rule_8932e57a0540_5 (e : Evidence) :
    review check_8932e57a0540_5 e = .found ↔ (e check_8932e57a0540_5).applicable = .yes ∧
      (documented check_8932e57a0540_5 e check_8932e57a0540_5.first ∨ documented check_8932e57a0540_5 e check_8932e57a0540_5.second) :=
  found_iff check_8932e57a0540_5 e
example : tests check_8932e57a0540_5 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第七条（节选）　在林地保护和利用管理中做出显著成绩的单位或个人，由各级人民政府或林业主管部门给予表彰和奖励。
机关承办候选逐项核对
-/
def check_2e959ad86fb5_7 : Rule :=
  ⟨"在林地保护和利用管理中做出显著成绩的单位或个人，", "各级人民政府", "林业主管部门", "给予表彰和奖励"⟩
theorem rule_2e959ad86fb5_7 (e : Evidence) :
    review check_2e959ad86fb5_7 e = .found ↔ (e check_2e959ad86fb5_7).applicable = .yes ∧
      (documented check_2e959ad86fb5_7 e check_2e959ad86fb5_7.first ∨ documented check_2e959ad86fb5_7 e check_2e959ad86fb5_7.second) :=
  found_iff check_2e959ad86fb5_7 e
example : tests check_2e959ad86fb5_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第三十二条（节选）　无烟草专卖零售许可证经营烟草制品零售业务的，由市场监督管理部门或烟草专卖行政主管部门责令停止经营烟草制品零售业务，
机关承办候选逐项核对
-/
def check_a833291cc530_32 : Rule :=
  ⟨"无烟草专卖零售许可证经营烟草制品零售业务的，", "市场监督管理部门", "烟草专卖行政主管部门", "责令停止经营烟草制品零售业务"⟩
theorem rule_a833291cc530_32 (e : Evidence) :
    review check_a833291cc530_32 e = .found ↔ (e check_a833291cc530_32).applicable = .yes ∧
      (documented check_a833291cc530_32 e check_a833291cc530_32.first ∨ documented check_a833291cc530_32 e check_a833291cc530_32.second) :=
  found_iff check_a833291cc530_32 e
example : tests check_a833291cc530_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十四条（节选）　自留山和责任山的绿化期限，由农村集体经济组织或者村民委员会根据本县的绿化目标决定。
机关承办候选逐项核对
-/
def check_6a51f6bb66ea_14 : Rule :=
  ⟨"自留山和责任山的绿化期限，", "农村集体经济组织", "村民委员会", "根据本县的绿化目标决定"⟩
theorem rule_6a51f6bb66ea_14 (e : Evidence) :
    review check_6a51f6bb66ea_14 e = .found ↔ (e check_6a51f6bb66ea_14).applicable = .yes ∧
      (documented check_6a51f6bb66ea_14 e check_6a51f6bb66ea_14.first ∨ documented check_6a51f6bb66ea_14 e check_6a51f6bb66ea_14.second) :=
  found_iff check_6a51f6bb66ea_14 e
example : tests check_6a51f6bb66ea_14 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十八条（节选）　违反本条例规定，不按照规定履行优待老年人义务或者不明示优待服务内容的，由其主管部门或者所在地人民政府责令改正，
机关承办候选逐项核对
-/
def check_829fc067c267_68 : Rule :=
  ⟨"违反本条例规定，不按照规定履行优待老年人义务或者不明示优待服务内容的，", "其主管部门", "所在地人民政府", "责令改正"⟩
theorem rule_829fc067c267_68 (e : Evidence) :
    review check_829fc067c267_68 e = .found ↔ (e check_829fc067c267_68).applicable = .yes ∧
      (documented check_829fc067c267_68 e check_829fc067c267_68.first ∨ documented check_829fc067c267_68 e check_829fc067c267_68.second) :=
  found_iff check_829fc067c267_68 e
example : tests check_829fc067c267_68 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十七条（节选）　违反本条例第二十六条第一款第四项规定，重点用能单位未建设能耗在线监测系统的，由节能主管部门或者有关部门责令限期整改；
机关承办候选逐项核对
-/
def check_e23e4cd68bef_37 : Rule :=
  ⟨"违反本条例第二十六条第一款第四项规定，重点用能单位未建设能耗在线监测系统的，", "节能主管部门", "有关部门", "责令限期整改"⟩
theorem rule_e23e4cd68bef_37 (e : Evidence) :
    review check_e23e4cd68bef_37 e = .found ↔ (e check_e23e4cd68bef_37).applicable = .yes ∧
      (documented check_e23e4cd68bef_37 e check_e23e4cd68bef_37.first ∨ documented check_e23e4cd68bef_37 e check_e23e4cd68bef_37.second) :=
  found_iff check_e23e4cd68bef_37 e
example : tests check_e23e4cd68bef_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
