import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第九条（节选）　对不可移动文物保存特别丰富、历史建筑集中成片、保留着传统格局和历史风貌的城市、镇、街道、村庄，由文物主管部门会同规划、房产等主管部门进行调查和初步论证，
会同机构与办理环节
-/
def check_6d93b3acc809_9 : Rule :=
  ⟨"对不可移动文物保存特别丰富、历史建筑集中成片、保留着传统格局和历史风貌的城市、镇、街道、村庄，由文物主管部门", "规划、房产等主管部门", "进行调查和初步论证", false⟩
theorem rule_6d93b3acc809_9 (e : Evidence) :
    review check_6d93b3acc809_9 e = .matched ↔ confirmed check_6d93b3acc809_9 e :=
  matched_iff check_6d93b3acc809_9 e
example : tests check_6d93b3acc809_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十条（节选）　专项资金的使用办法，由市科技行政部门会同财政部门制定。
会同机构与办理环节
-/
def check_48f4f5e7cbf3_10 : Rule :=
  ⟨"专项资金的使用办法，由市科技行政部门", "财政部门", "制定", false⟩
theorem rule_48f4f5e7cbf3_10 (e : Evidence) :
    review check_48f4f5e7cbf3_10 e = .matched ↔ confirmed check_48f4f5e7cbf3_10 e :=
  matched_iff check_48f4f5e7cbf3_10 e
example : tests check_48f4f5e7cbf3_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第二十一条（节选）　市科技行政部门会同相关部门及行业协会组织开展科技中介服务机构信誉评价，
会同机构与办理环节
-/
def check_48f4f5e7cbf3_21 : Rule :=
  ⟨"市科技行政部门", "相关部门及行业协会", "组织开展科技中介服务机构信誉评价", false⟩
theorem rule_48f4f5e7cbf3_21 (e : Evidence) :
    review check_48f4f5e7cbf3_21 e = .matched ↔ confirmed check_48f4f5e7cbf3_21 e :=
  matched_iff check_48f4f5e7cbf3_21 e
example : tests check_48f4f5e7cbf3_21 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十四条（节选）　属于占用人行道设置交通标志杆、路灯杆、电杆、消火栓、邮筒、废物箱、公共交通站牌（亭）等设施的，由产权单位会同城市市政设施管理机构确定设置位置，
会同机构与办理环节
-/
def check_ab2ca66d99b5_24 : Rule :=
  ⟨"属于占用人行道设置交通标志杆、路灯杆、电杆、消火栓、邮筒、废物箱、公共交通站牌（亭）等设施的，由产权单位", "城市市政设施管理机构", "确定设置位置", false⟩
theorem rule_ab2ca66d99b5_24 (e : Evidence) :
    review check_ab2ca66d99b5_24 e = .matched ↔ confirmed check_ab2ca66d99b5_24 e :=
  matched_iff check_ab2ca66d99b5_24 e
example : tests check_ab2ca66d99b5_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
